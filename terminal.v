module termkit

import encoding.base64
import termkit.style

// QueryKind selects a terminal query. Replies are decoded into ordinary
// messages by decode_terminal_report when term.ui passes them through.

pub enum QueryKind {
	device_attrs
	bg_color
	fg_color
	cursor_pos
	clipboard_read
}

// terminal_query builds the escape sequence for a terminal query.
pub fn terminal_query(kind QueryKind) string {
	return match kind {
		.device_attrs { '\x1b[c' }
		.bg_color { '\x1b]11;?\x1b\\' }
		.fg_color { '\x1b]10;?\x1b\\' }
		.cursor_pos { '\x1b[6n' }
		.clipboard_read { '\x1b]52;c;?\x1b\\' }
	}
}

// query_terminal asks the terminal a capability question. The reply, if any,
// arrives as raw input.
pub fn query_terminal(kind QueryKind) Cmd {
	return Cmd(QueryCmd{ kind: kind })
}

// QueryCmd writes a terminal query sequence.
pub struct QueryCmd {
pub:
	kind QueryKind
}

// TerminalColor is a 16-bit-per-channel color reported by OSC 10/11.
pub struct TerminalColor {
pub:
	r u16
	g u16
	b u16
}

// rgb converts a reported color to the 8-bit color used by termkit.style.
pub fn (c TerminalColor) rgb() style.Rgb {
	return style.rgb(u8(c.r >> 8), u8(c.g >> 8), u8(c.b >> 8))
}

// is_dark reports whether the reported color is closer to black than white.
// It uses the usual perceived-luminance weights rather than a plain average.
pub fn (c TerminalColor) is_dark() bool {
	luma := 0.299 * f64(c.r) + 0.587 * f64(c.g) + 0.114 * f64(c.b)
	return luma < 32768.0
}

// BackgroundColorMsg carries the terminal's reported background color.
pub struct BackgroundColorMsg {
pub:
	color TerminalColor
}

// ForegroundColorMsg carries the terminal's reported foreground color.
pub struct ForegroundColorMsg {
pub:
	color TerminalColor
}

// CursorPositionMsg carries the terminal cursor position from a CSI 6n reply.
// x and y are zero-based, like Cursor, so they can be used directly with it.
pub struct CursorPositionMsg {
pub:
	x int
	y int
}

// DeviceAttrsMsg carries the identifiers from a CSI c device-attribute reply.
pub struct DeviceAttrsMsg {
pub:
	ids []int
}

fn hex_value(ch u8) ?u16 {
	if ch >= `0` && ch <= `9` {
		return u16(ch - `0`)
	}
	if ch >= `a` && ch <= `f` {
		return u16(ch - `a` + 10)
	}
	if ch >= `A` && ch <= `F` {
		return u16(ch - `A` + 10)
	}
	return none
}

fn hex_word(s string) ?u16 {
	if s.len == 0 || s.len > 4 {
		return none
	}
	mut value := u16(0)
	for ch in s.bytes() {
		digit := hex_value(ch) or { return none }
		value = value * 16 + digit
	}
	return value
}

fn dec_value(s string) ?int {
	if s.len == 0 {
		return none
	}
	for ch in s.bytes() {
		if ch < `0` || ch > `9` {
			return none
		}
	}
	return s.int()
}

// osc_body returns the payload of an OSC sequence after prefix. Both the ST
// (ESC backslash) and BEL terminators are accepted.
fn osc_body(raw string, prefix string) ?string {
	if !raw.starts_with(prefix) {
		return none
	}
	rest := raw[prefix.len..]
	mut end := -1
	for i in 0 .. rest.len {
		ch := rest[i]
		if ch == 0x07 || (ch == 0x1b && i + 1 < rest.len && rest[i + 1] == `\\`) {
			end = i
			break
		}
	}
	if end < 0 {
		// An unterminated OSC payload may be a partial reply; never decode it.
		return none
	}
	return rest[..end]
}

// parse_color_report decodes an OSC 10/11 rgb:rrrr/gggg/bbbb reply.
pub fn parse_color_report(raw string) ?TerminalColor {
	body := osc_body(raw, '\x1b]11;') or {
		osc_body(raw, '\x1b]10;') or { return none }
	}
	if !body.starts_with('rgb:') {
		return none
	}
	parts := body[4..].split('/')
	if parts.len != 3 {
		return none
	}
	r := hex_word(parts[0]) or { return none }
	g := hex_word(parts[1]) or { return none }
	b := hex_word(parts[2]) or { return none }
	return TerminalColor{ r: r, g: g, b: b }
}

// parse_cursor_position decodes a CSI row;colR reply into zero-based x/y.
pub fn parse_cursor_position(raw string) ?CursorPositionMsg {
	if !raw.starts_with('\x1b[') || !raw.ends_with('R') {
		return none
	}
	parts := raw[2..raw.len - 1].split(';')
	if parts.len != 2 {
		return none
	}
	row := dec_value(parts[0]) or { return none }
	col := dec_value(parts[1]) or { return none }
	if row < 1 || col < 1 {
		return none
	}
	return CursorPositionMsg{ x: col - 1, y: row - 1 }
}

// parse_device_attrs decodes a CSI ?a;b;c reply.
pub fn parse_device_attrs(raw string) ?DeviceAttrsMsg {
	if !raw.starts_with('\x1b[?') || !raw.ends_with('c') {
		return none
	}
	body := raw[3..raw.len - 1]
	mut ids := []int{}
	for part in body.split(';') {
		id := dec_value(part) or { return none }
		ids << id
	}
	if ids.len == 0 {
		return none
	}
	return DeviceAttrsMsg{ ids: ids }
}

// parse_clipboard_reply decodes the base64 payload of an OSC 52 read reply.
pub fn parse_clipboard_reply(raw string) ?string {
	body := osc_body(raw, '\x1b]52;c;') or { return none }
	return base64.decode_str(body)
}

// decode_terminal_report turns a raw terminal reply into a message. It returns
// none for text that is not a recognised report, so callers can fall through
// to ordinary key decoding.
pub fn decode_terminal_report(raw string) ?Msg {
	if raw.starts_with('\x1b]11;') || raw.starts_with('\x1b]10;') {
		color := parse_color_report(raw) or { return none }
		if raw.starts_with('\x1b]11;') {
			return BackgroundColorMsg{ color: color }
		}
		return ForegroundColorMsg{ color: color }
	}
	if raw.starts_with('\x1b]52;') {
		text := parse_clipboard_reply(raw) or { return none }
		return ClipboardMsg{ text: text }
	}
	if raw.starts_with('\x1b[?') && raw.ends_with('c') {
		if attrs := parse_device_attrs(raw) {
			return attrs
		}
	}
	if raw.starts_with('\x1b[') && raw.ends_with('R') {
		if pos := parse_cursor_position(raw) {
			return pos
		}
	}
	return none
}

// osc52_encode wraps text in an OSC52 clipboard-write sequence.
pub fn osc52_encode(text string) string {
	return '\x1b]52;c;' + base64.encode_str(text) + '\x1b\\'
}

// copy_to_clipboard writes text to the terminal clipboard via OSC52.
pub fn copy_to_clipboard(text string) Cmd {
	return Cmd(ClipboardCmd{ text: text })
}

// ClipboardCmd writes its text to the clipboard.
pub struct ClipboardCmd {
pub:
	text string
}

// ClipboardMsg carries text read from the clipboard via OSC 52.
pub struct ClipboardMsg {
pub:
	text string
}

// EnvMsg carries environment variables captured by read_env.
pub struct EnvMsg {
pub:
	vars map[string]string
}

// EnvCmd captures environment variables into an EnvMsg.
pub struct EnvCmd {
pub:
	keys []string
}

// read_env captures the listed environment variables into an EnvMsg.
pub fn read_env(keys []string) Cmd {
	return Cmd(EnvCmd{ keys: keys })
}

// CursorShape selects the terminal cursor shape (DECSCUSR).
pub enum CursorShape {
	block
	underline
	bar
}

// Cursor describes a terminal cursor: position, color, shape and blink.
pub struct Cursor {
pub:
	x     int
	y     int
	color string
	shape CursorShape = .block
	blink bool
}

// cursor_sequences builds the escape sequences for a cursor: position,
// DECSCUSR shape and OSC 12 color. Empty color skips the color sequence.
pub fn cursor_sequences(c Cursor) string {
	mut out := '\x1b[${c.y + 1};${c.x + 1}H'
	shape_n := match c.shape {
		.block {
			if c.blink { 1 } else { 2 }
		}
		.underline {
			if c.blink { 3 } else { 4 }
		}
		.bar {
			if c.blink { 5 } else { 6 }
		}
	}
	out += '\x1b[${shape_n} q'
	if c.color != '' {
		out += '\x1b]12;${c.color}\x1b\\'
	}
	return out
}

// set_cursor moves the terminal cursor and sets its shape and color.
pub fn set_cursor(c Cursor) Cmd {
	return Cmd(CursorCmd{ cursor: c })
}

// CursorCmd applies a cursor description to the terminal.
pub struct CursorCmd {
pub:
	cursor Cursor
}

// task_progress_seq builds the task progress sequence (state 0-4, value
// 0-100): 0 removes progress, 1 is normal, 2 is error, 3 is indeterminate,
// 4 is paused.
pub fn task_progress_seq(state int, value int) string {
	v := if value < 0 {
		0
	} else if value > 100 {
		100
	} else {
		value
	}
	s := if state < 0 {
		0
	} else if state > 4 {
		4
	} else {
		state
	}
	return '\x1b]9;4;${s};${v}\x1b\\'
}

// set_task_progress reports OS-level task progress (taskbar/dock).
pub fn set_task_progress(state int, value int) Cmd {
	return Cmd(TaskProgressCmd{ state: state, value: value })
}

// TaskProgressCmd writes a task progress sequence.
pub struct TaskProgressCmd {
pub:
	state int
	value int
}

// TaskState is the state reported to the OS taskbar or dock.
pub enum TaskState {
	remove
	normal
	error
	indeterminate
	paused
}

// TaskStatus is a typed view of OS-level progress. Value is a percentage and
// is ignored by the indeterminate and remove states.
pub struct TaskStatus {
pub:
	state TaskState = .normal
	value int
}

// seq returns the OSC sequence for this status.
pub fn (s TaskStatus) seq() string {
	return task_progress_seq(int(s.state), s.value)
}

// set_task_status reports a typed TaskStatus to the OS taskbar or dock.
pub fn set_task_status(status TaskStatus) Cmd {
	return Cmd(TaskProgressCmd{ state: int(status.state), value: status.value })
}
