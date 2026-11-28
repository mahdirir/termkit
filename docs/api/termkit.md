# module termkit


## Contents
- [Constants](#Constants)
- [batch](#batch)
- [batch_array](#batch_array)
- [clear_screen](#clear_screen)
- [cmd_fn](#cmd_fn)
- [color_profile_from_env](#color_profile_from_env)
- [context_cancelled](#context_cancelled)
- [copy_to_clipboard](#copy_to_clipboard)
- [cursor_sequences](#cursor_sequences)
- [decode_terminal_report](#decode_terminal_report)
- [delivered_msgs](#delivered_msgs)
- [detect_color_profile](#detect_color_profile)
- [every](#every)
- [exec_cmd](#exec_cmd)
- [interrupt](#interrupt)
- [key_for_event](#key_for_event)
- [key_name](#key_name)
- [log_to_file](#log_to_file)
- [modifiers_from](#modifiers_from)
- [msg_cmd](#msg_cmd)
- [new_program](#new_program)
- [new_renderer](#new_renderer)
- [osc52_encode](#osc52_encode)
- [parse_clipboard_reply](#parse_clipboard_reply)
- [parse_color_report](#parse_color_report)
- [parse_cursor_position](#parse_cursor_position)
- [parse_device_attrs](#parse_device_attrs)
- [query_terminal](#query_terminal)
- [quit](#quit)
- [read_env](#read_env)
- [resume](#resume)
- [rgb_to_ansi256](#rgb_to_ansi256)
- [rgb_to_basic](#rgb_to_basic)
- [sequence](#sequence)
- [sequence_array](#sequence_array)
- [set_color_profile](#set_color_profile)
- [set_cursor](#set_cursor)
- [set_task_progress](#set_task_progress)
- [set_task_status](#set_task_status)
- [set_window_title](#set_window_title)
- [single_rune_text](#single_rune_text)
- [suspend](#suspend)
- [task_progress_seq](#task_progress_seq)
- [terminal_query](#terminal_query)
- [tick](#tick)
- [write_line](#write_line)
- [ColorProfile.from](#ColorProfile.from)
- [CursorShape.from](#CursorShape.from)
- [KeyEventKind.from](#KeyEventKind.from)
- [Modifiers.from](#Modifiers.from)
- [Modifiers.zero](#Modifiers.zero)
- [MouseAction.from](#MouseAction.from)
- [MouseButton.from](#MouseButton.from)
- [QueryKind.from](#QueryKind.from)
- [ScrollDirection.from](#ScrollDirection.from)
- [TaskState.from](#TaskState.from)
- [Model](#Model)
- [Msg](#Msg)
- [Cmd](#Cmd)
- [CmdFn](#CmdFn)
- [ColorProfile](#ColorProfile)
- [CursorShape](#CursorShape)
- [KeyEventKind](#KeyEventKind)
- [Modifiers](#Modifiers)
  - [is_empty](#is_empty)
  - [has](#has)
  - [all](#all)
  - [set](#set)
  - [set_all](#set_all)
  - [clear](#clear)
  - [clear_all](#clear_all)
  - [toggle](#toggle)
- [MouseAction](#MouseAction)
- [MouseButton](#MouseButton)
- [QueryKind](#QueryKind)
- [ScrollDirection](#ScrollDirection)
- [TaskState](#TaskState)
- [BackgroundColorMsg](#BackgroundColorMsg)
- [BatchCmd](#BatchCmd)
- [Binding](#Binding)
  - [matches](#matches)
  - [help_text](#help_text)
- [BlurMsg](#BlurMsg)
- [ClearScreenMsg](#ClearScreenMsg)
- [ClipboardCmd](#ClipboardCmd)
- [ClipboardMsg](#ClipboardMsg)
- [ColorProfileMsg](#ColorProfileMsg)
- [Cursor](#Cursor)
- [CursorCmd](#CursorCmd)
- [CursorPositionMsg](#CursorPositionMsg)
- [DeviceAttrsMsg](#DeviceAttrsMsg)
- [EnvCmd](#EnvCmd)
- [EnvMsg](#EnvMsg)
- [ErrorMsg](#ErrorMsg)
- [EveryCmd](#EveryCmd)
- [ExecCmd](#ExecCmd)
- [ExecDoneMsg](#ExecDoneMsg)
- [FocusMsg](#FocusMsg)
- [ForegroundColorMsg](#ForegroundColorMsg)
- [InterruptMsg](#InterruptMsg)
- [KeyBinding](#KeyBinding)
- [KeyMap](#KeyMap)
  - [bind](#bind)
  - [resolve](#resolve)
  - [resolve_msg](#resolve_msg)
  - [unbind](#unbind)
  - [set_enabled](#set_enabled)
  - [help](#help)
  - [help_width](#help_width)
- [KeyMsg](#KeyMsg)
  - [is_ctrl](#is_ctrl)
  - [is_shift](#is_shift)
  - [is_alt](#is_alt)
  - [is_press](#is_press)
  - [text](#text)
- [LogMsg](#LogMsg)
- [MouseMsg](#MouseMsg)
- [MsgCmd](#MsgCmd)
- [NoCmd](#NoCmd)
- [NoopMsg](#NoopMsg)
- [PasteEndMsg](#PasteEndMsg)
- [PasteMsg](#PasteMsg)
- [PasteStartMsg](#PasteStartMsg)
- [Program](#Program)
  - [send](#send)
  - [process_queue](#process_queue)
  - [view](#view)
  - [run](#run)
  - [repaint](#repaint)
  - [suspend](#suspend)
  - [resume](#resume)
  - [release_terminal](#release_terminal)
  - [restore_terminal](#restore_terminal)
- [ProgramOpts](#ProgramOpts)
- [QueryCmd](#QueryCmd)
- [QuitMsg](#QuitMsg)
- [Renderer](#Renderer)
  - [set_profile](#set_profile)
  - [resize](#resize)
  - [clear](#clear)
  - [set_cell](#set_cell)
  - [draw_text](#draw_text)
  - [frame](#frame)
  - [enter](#enter)
  - [leave](#leave)
- [ResumeMsg](#ResumeMsg)
- [SequenceCmd](#SequenceCmd)
- [SuspendMsg](#SuspendMsg)
- [TaskProgressCmd](#TaskProgressCmd)
- [TaskStatus](#TaskStatus)
  - [seq](#seq)
- [TerminalColor](#TerminalColor)
  - [rgb](#rgb)
  - [is_dark](#is_dark)
- [TickCmd](#TickCmd)
- [TickMsg](#TickMsg)
- [TitleMsg](#TitleMsg)
- [WindowSizeMsg](#WindowSizeMsg)
- [WriteLineMsg](#WriteLineMsg)

## Constants
```v
const no_cmd = Cmd(NoCmd{})
```

no_cmd is the command that does nothing.

[[Return to contents]](#Contents)

```v
const key_enter = 'enter'
```

key_enter is the name of the Enter key.

[[Return to contents]](#Contents)

```v
const key_tab = 'tab'
```

key_tab is the name of the Tab key.

[[Return to contents]](#Contents)

```v
const key_esc = 'esc'
```

key_esc is the name of the Escape key.

[[Return to contents]](#Contents)

```v
const key_space = ' '
```

key_space is the name of the Space key.

[[Return to contents]](#Contents)

```v
const key_backspace = 'backspace'
```

key_backspace is the name of the Backspace key.

[[Return to contents]](#Contents)

```v
const key_delete = 'delete'
```

key_delete is the name of the Delete key.

[[Return to contents]](#Contents)

```v
const key_up = 'up'
```

key_up is the name of the Up arrow.

[[Return to contents]](#Contents)

```v
const key_down = 'down'
```

key_down is the name of the Down arrow.

[[Return to contents]](#Contents)

```v
const key_left = 'left'
```

key_left is the name of the Left arrow.

[[Return to contents]](#Contents)

```v
const key_right = 'right'
```

key_right is the name of the Right arrow.

[[Return to contents]](#Contents)

```v
const key_home = 'home'
```

key_home is the name of the Home key.

[[Return to contents]](#Contents)

```v
const key_end = 'end'
```

key_end is the name of the End key.

[[Return to contents]](#Contents)

```v
const key_page_up = 'pgup'
```

key_page_up is the name of the Page Up key.

[[Return to contents]](#Contents)

```v
const key_page_down = 'pgdown'
```

key_page_down is the name of the Page Down key.

[[Return to contents]](#Contents)

```v
const key_insert = 'insert'
```

key_insert is the name of the Insert key.

[[Return to contents]](#Contents)

```v
const key_ctrl_c = 'ctrl+c'
```

key_ctrl_c is the name of the Ctrl+C key combination.

[[Return to contents]](#Contents)

```v
const attr_bold = u8(1)
```

attr_bold marks a cell as bold.

[[Return to contents]](#Contents)

```v
const attr_italic = u8(2)
```

attr_italic marks a cell as italic.

[[Return to contents]](#Contents)

```v
const attr_underline = u8(4)
```

attr_underline marks a cell as underlined.

[[Return to contents]](#Contents)

```v
const attr_reverse = u8(8)
```

attr_reverse marks a cell as reverse video.

[[Return to contents]](#Contents)

## batch
```v
fn batch(cmds ...Cmd) Cmd
```

batch runs the given commands without a guaranteed order.

[[Return to contents]](#Contents)

## batch_array
```v
fn batch_array(cmds []Cmd) Cmd
```

batch_array is batch, taking an array of commands.

[[Return to contents]](#Contents)

## clear_screen
```v
fn clear_screen() Cmd
```

clear_screen asks the runtime to clear the screen and repaint the frame.

[[Return to contents]](#Contents)

## cmd_fn
```v
fn cmd_fn(f fn () Msg) Cmd
```

cmd_fn wraps a non-capturing function as a command.

Always use this constructor instead of relying on implicit coercion to Cmd: coercion in an argument position can lose the variant tag.

[[Return to contents]](#Contents)

## color_profile_from_env
```v
fn color_profile_from_env(no_color string, colorterm string, term_name string) ColorProfile
```

color_profile_from_env derives a profile from the usual environment variables. Keeping this pure makes it testable without touching the process environment.

[[Return to contents]](#Contents)

## context_cancelled
```v
fn context_cancelled(ctx context.Context) bool
```

context_cancelled reports whether ctx has been cancelled.

[[Return to contents]](#Contents)

## copy_to_clipboard
```v
fn copy_to_clipboard(text string) Cmd
```

copy_to_clipboard writes text to the terminal clipboard via OSC52.

[[Return to contents]](#Contents)

## cursor_sequences
```v
fn cursor_sequences(c Cursor) string
```

cursor_sequences builds the escape sequences for a cursor: position, DECSCUSR shape and OSC 12 color. Empty color skips the color sequence.

[[Return to contents]](#Contents)

## decode_terminal_report
```v
fn decode_terminal_report(raw string) ?Msg
```

decode_terminal_report turns a raw terminal reply into a message. It returns none for text that is not a recognised report, so callers can fall through to ordinary key decoding.

[[Return to contents]](#Contents)

## delivered_msgs
```v
fn delivered_msgs(cmd Cmd) []Msg
```

delivered_msgs returns the messages a command would deliver without running timers or command functions. It is useful for asserting model transitions.

[[Return to contents]](#Contents)

## detect_color_profile
```v
fn detect_color_profile() ColorProfile
```

detect_color_profile reads the process environment and returns the profile.

[[Return to contents]](#Contents)

## every
```v
fn every(id int, d time.Duration, produce fn (i64) Msg) Cmd
```

every produces a message on every interval d.

[[Return to contents]](#Contents)

## exec_cmd
```v
fn exec_cmd(id int, path string, args []string) Cmd
```

exec_cmd runs path with args while the terminal is suspended, then delivers an ExecDoneMsg with id. The command runs synchronously inside the frame loop, like an interactive `$EDITOR` invocation.

[[Return to contents]](#Contents)

## interrupt
```v
fn interrupt() Cmd
```

interrupt asks the runtime to stop the program as an interrupt (Ctrl-C). It is distinct from quit so models can tell the two apart.

[[Return to contents]](#Contents)

## key_for_event
```v
fn key_for_event(e &tui.Event) string
```

key_for_event returns the key name carried by a term.ui event. Printable text is preferred so UTF-8 and IME input survive; control characters, NUL padding and raw escape sequences are not text and must not mask the decoded key name (arrows, function keys, Enter, Backspace and friends all arrive with bytes in Event.utf8).

[[Return to contents]](#Contents)

## key_name
```v
fn key_name(code tui.KeyCode) string
```

key_name converts a term.ui key code to a stable name.

Printable ASCII is returned as the character itself. Special keys use the short names above, and function keys use `f1` through `f24`.

[[Return to contents]](#Contents)

## log_to_file
```v
fn log_to_file(path string, message string) Cmd
```

log_to_file asks the runtime to append message to a log file.

[[Return to contents]](#Contents)

## modifiers_from
```v
fn modifiers_from(m tui.Modifiers) Modifiers
```

modifiers_from converts term.ui modifiers to termkit modifiers.

[[Return to contents]](#Contents)

## msg_cmd
```v
fn msg_cmd(msg Msg) Cmd
```

msg_cmd builds a command that delivers msg.

[[Return to contents]](#Contents)

## new_program
```v
fn new_program(model Model, opts ProgramOpts) Program
```

new_program creates a Program for model.

[[Return to contents]](#Contents)

## new_renderer
```v
fn new_renderer(width int, height int, profile ColorProfile) Renderer
```

new_renderer creates a blank renderer of the given size.

[[Return to contents]](#Contents)

## osc52_encode
```v
fn osc52_encode(text string) string
```

osc52_encode wraps text in an OSC52 clipboard-write sequence.

[[Return to contents]](#Contents)

## parse_clipboard_reply
```v
fn parse_clipboard_reply(raw string) ?string
```

parse_clipboard_reply decodes the base64 payload of an OSC 52 read reply.

[[Return to contents]](#Contents)

## parse_color_report
```v
fn parse_color_report(raw string) ?TerminalColor
```

parse_color_report decodes an OSC 10/11 rgb:rrrr/gggg/bbbb reply.

[[Return to contents]](#Contents)

## parse_cursor_position
```v
fn parse_cursor_position(raw string) ?CursorPositionMsg
```

parse_cursor_position decodes a CSI row;colR reply into zero-based x/y.

[[Return to contents]](#Contents)

## parse_device_attrs
```v
fn parse_device_attrs(raw string) ?DeviceAttrsMsg
```

parse_device_attrs decodes a CSI ?a;b;c reply.

[[Return to contents]](#Contents)

## query_terminal
```v
fn query_terminal(kind QueryKind) Cmd
```

query_terminal asks the terminal a capability question. The reply, if any, arrives as raw input.

[[Return to contents]](#Contents)

## quit
```v
fn quit() Cmd
```

quit asks the runtime to stop the program.

[[Return to contents]](#Contents)

## read_env
```v
fn read_env(keys []string) Cmd
```

read_env captures the listed environment variables into an EnvMsg.

[[Return to contents]](#Contents)

## resume
```v
fn resume() Cmd
```

resume asks the runtime to re-enter the alternate screen and repaint.

[[Return to contents]](#Contents)

## rgb_to_ansi256
```v
fn rgb_to_ansi256(r int, g int, b int) u8
```

rgb_to_ansi256 maps a 24-bit color to the xterm 256-color cube and greys.

[[Return to contents]](#Contents)

## rgb_to_basic
```v
fn rgb_to_basic(r int, g int, b int) u8
```

rgb_to_basic maps a 24-bit color to one of the eight ANSI base colors.

[[Return to contents]](#Contents)

## sequence
```v
fn sequence(cmds ...Cmd) Cmd
```

sequence runs the given commands in order.

[[Return to contents]](#Contents)

## sequence_array
```v
fn sequence_array(cmds []Cmd) Cmd
```

sequence_array is sequence, taking an array of commands.

[[Return to contents]](#Contents)

## set_color_profile
```v
fn set_color_profile(profile ColorProfile) Cmd
```

set_color_profile forces the renderer to use profile from the next frame on.

[[Return to contents]](#Contents)

## set_cursor
```v
fn set_cursor(c Cursor) Cmd
```

set_cursor moves the terminal cursor and sets its shape and color.

[[Return to contents]](#Contents)

## set_task_progress
```v
fn set_task_progress(state int, value int) Cmd
```

set_task_progress reports OS-level task progress (taskbar/dock).

[[Return to contents]](#Contents)

## set_task_status
```v
fn set_task_status(status TaskStatus) Cmd
```

set_task_status reports a typed TaskStatus to the OS taskbar or dock.

[[Return to contents]](#Contents)

## set_window_title
```v
fn set_window_title(title string) Cmd
```

set_window_title asks the runtime to change the terminal title.

[[Return to contents]](#Contents)

## single_rune_text
```v
fn single_rune_text(s string) bool
```

single_rune_text reports whether s holds exactly one Unicode scalar. It distinguishes printable text such as 'é' from named keys such as 'enter'.

[[Return to contents]](#Contents)

## suspend
```v
fn suspend() Cmd
```

suspend asks the runtime to leave the alternate screen and restore the terminal.

[[Return to contents]](#Contents)

## task_progress_seq
```v
fn task_progress_seq(state int, value int) string
```

task_progress_seq builds the task progress sequence (state 0-4, value 0-100): 0 removes progress, 1 is normal, 2 is error, 3 is indeterminate, 4 is paused.

[[Return to contents]](#Contents)

## terminal_query
```v
fn terminal_query(kind QueryKind) string
```

terminal_query builds the escape sequence for a terminal query.

[[Return to contents]](#Contents)

## tick
```v
fn tick(id int, d time.Duration, produce fn (i64) Msg) Cmd
```

tick produces one message after d has elapsed. The callback receives the timestamp at which the message is generated.

[[Return to contents]](#Contents)

## write_line
```v
fn write_line(text string) Cmd
```

write_line asks the runtime to write a line outside the rendered frame.

[[Return to contents]](#Contents)

## ColorProfile.from
```v
fn ColorProfile.from[W](input W) !ColorProfile
```

from returns the `ColorProfile` value of an integer or of a field name, or an error if there is none.

[[Return to contents]](#Contents)

## CursorShape.from
```v
fn CursorShape.from[W](input W) !CursorShape
```

from returns the `CursorShape` value of an integer or of a field name, or an error if there is none.

[[Return to contents]](#Contents)

## KeyEventKind.from
```v
fn KeyEventKind.from[W](input W) !KeyEventKind
```

from returns the `KeyEventKind` value of an integer or of a field name, or an error if there is none.

[[Return to contents]](#Contents)

## Modifiers.from
```v
fn Modifiers.from[W](input W) !Modifiers
```

from returns the `Modifiers` value of an integer or of a field name, or an error if there is none.

[[Return to contents]](#Contents)

## Modifiers.zero
```v
fn Modifiers.zero() Modifiers
```

zero returns a `Modifiers` value with no flags set.

[[Return to contents]](#Contents)

## MouseAction.from
```v
fn MouseAction.from[W](input W) !MouseAction
```

from returns the `MouseAction` value of an integer or of a field name, or an error if there is none.

[[Return to contents]](#Contents)

## MouseButton.from
```v
fn MouseButton.from[W](input W) !MouseButton
```

from returns the `MouseButton` value of an integer or of a field name, or an error if there is none.

[[Return to contents]](#Contents)

## QueryKind.from
```v
fn QueryKind.from[W](input W) !QueryKind
```

from returns the `QueryKind` value of an integer or of a field name, or an error if there is none.

[[Return to contents]](#Contents)

## ScrollDirection.from
```v
fn ScrollDirection.from[W](input W) !ScrollDirection
```

from returns the `ScrollDirection` value of an integer or of a field name, or an error if there is none.

[[Return to contents]](#Contents)

## TaskState.from
```v
fn TaskState.from[W](input W) !TaskState
```

from returns the `TaskState` value of an integer or of a field name, or an error if there is none.

[[Return to contents]](#Contents)

## Model
```v
interface Model {
mut:
	init() Cmd
	update(Msg) (Model, Cmd)
	view() string
}
```

Model is the state of an MVU program. init returns the first command, update handles a message and returns the next model plus a command, and view renders the current state.

[[Return to contents]](#Contents)

## Msg
```v
interface Msg {}
```

Msg is the marker interface for everything that can be delivered to a model's update method. Any type that implements it can be sent.

[[Return to contents]](#Contents)

## Cmd
```v
type Cmd = NoCmd
	| MsgCmd
	| CmdFn
	| BatchCmd
	| SequenceCmd
	| TickCmd
	| EveryCmd
	| ExecCmd
	| QueryCmd
	| ClipboardCmd
	| EnvCmd
	| CursorCmd
	| TaskProgressCmd
```

Cmd is a request for side effects from an update. It is a sum type rather than a bare function so that messages and timers remain ordinary values.

[[Return to contents]](#Contents)

## CmdFn
```v
type CmdFn = fn () Msg
```

CmdFn computes a message when the runtime dispatches it. Only non-capturing functions should be used here: V keeps closure contexts alive for the whole process.

[[Return to contents]](#Contents)

## ColorProfile
```v
enum ColorProfile {
	ascii
	ansi
	ansi256
	truecolor
}
```

ColorProfile describes how much color a terminal supports.

[[Return to contents]](#Contents)

## CursorShape
```v
enum CursorShape {
	block
	underline
	bar
}
```

CursorShape selects the terminal cursor shape (DECSCUSR).

[[Return to contents]](#Contents)

## KeyEventKind
```v
enum KeyEventKind {
	press
	release
	repeat
}
```

KeyEventKind distinguishes presses from releases and auto-repeat events.

[[Return to contents]](#Contents)

## Modifiers
```v
@[flag]
enum Modifiers {
	ctrl
	shift
	alt
}
```

Modifiers records the control keys held during a key or mouse event. Modifiers records the control keys held during a key or mouse event.

[[Return to contents]](#Contents)

## is_empty
```v
fn (e &Modifiers) is_empty() bool
```

is_empty returns true if no flags are set.

[[Return to contents]](#Contents)

## has
```v
fn (e &Modifiers) has(flag Modifiers) bool
```

has returns true if any of the flags in `flag` are set.

[[Return to contents]](#Contents)

## all
```v
fn (e &Modifiers) all(flag Modifiers) bool
```

all returns true if all the flags in `flag` are set.

[[Return to contents]](#Contents)

## set
```v
fn (mut e Modifiers) set(flag Modifiers)
```

set sets the flags in `flag`.

[[Return to contents]](#Contents)

## set_all
```v
fn (mut e Modifiers) set_all()
```

set_all sets all the flags.

[[Return to contents]](#Contents)

## clear
```v
fn (mut e Modifiers) clear(flag Modifiers)
```

clear clears the flags in `flag`.

[[Return to contents]](#Contents)

## clear_all
```v
fn (mut e Modifiers) clear_all()
```

clear_all clears all the flags.

[[Return to contents]](#Contents)

## toggle
```v
fn (mut e Modifiers) toggle(flag Modifiers)
```

toggle flips the flags in `flag`.

[[Return to contents]](#Contents)

## MouseAction
```v
enum MouseAction {
	down
	up
	move
	drag
	scroll
}
```

MouseAction describes what a MouseMsg represents.

[[Return to contents]](#Contents)

## MouseButton
```v
enum MouseButton {
	unknown
	left
	middle
	right
}
```

MouseButton identifies which button was involved in a mouse event.

[[Return to contents]](#Contents)

## QueryKind
```v
enum QueryKind {
	device_attrs
	bg_color
	fg_color
	cursor_pos
	clipboard_read
}
```

[[Return to contents]](#Contents)

## ScrollDirection
```v
enum ScrollDirection {
	none
	up
	down
	left
	right
}
```

ScrollDirection is the direction of a mouse scroll event.

[[Return to contents]](#Contents)

## TaskState
```v
enum TaskState {
	remove
	normal
	error
	indeterminate
	paused
}
```

TaskState is the state reported to the OS taskbar or dock.

[[Return to contents]](#Contents)

## BackgroundColorMsg
```v
struct BackgroundColorMsg {
pub:
	color TerminalColor
}
```

BackgroundColorMsg carries the terminal's reported background color.

[[Return to contents]](#Contents)

## BatchCmd
```v
struct BatchCmd {
pub:
	cmds []Cmd
}
```

BatchCmd runs its commands without a guaranteed order.

[[Return to contents]](#Contents)

## Binding
```v
struct Binding {
pub:
	keys        []string
	modifiers   Modifiers
	description string
pub mut:
	enabled bool = true
}
```

Binding is a declarative key binding without a command: one or more key names sharing help text. It is the source of truth help views render.

[[Return to contents]](#Contents)

## matches
```v
fn (b Binding) matches(key string, modifiers Modifiers) bool
```

matches reports whether the binding fires for the key event. Disabled bindings never match.

[[Return to contents]](#Contents)

## help_text
```v
fn (b Binding) help_text() string
```

help_text renders the binding as `ctrl+k, ctrl+j  move`.

[[Return to contents]](#Contents)

## BlurMsg
```v
struct BlurMsg {}
```

BlurMsg is delivered when the terminal loses focus.

[[Return to contents]](#Contents)

## ClearScreenMsg
```v
struct ClearScreenMsg {}
```

ClearScreenMsg asks the runtime to clear the screen and repaint the frame.

[[Return to contents]](#Contents)

## ClipboardCmd
```v
struct ClipboardCmd {
pub:
	text string
}
```

ClipboardCmd writes its text to the clipboard.

[[Return to contents]](#Contents)

## ClipboardMsg
```v
struct ClipboardMsg {
pub:
	text string
}
```

ClipboardMsg carries text read from the clipboard via OSC 52.

[[Return to contents]](#Contents)

## ColorProfileMsg
```v
struct ColorProfileMsg {
pub:
	profile ColorProfile
}
```

ColorProfileMsg overrides the profile used to render frames. It is mainly useful for tests and screenshots that need a deterministic palette.

[[Return to contents]](#Contents)

## Cursor
```v
struct Cursor {
pub:
	x     int
	y     int
	color string
	shape CursorShape = .block
	blink bool
}
```

Cursor describes a terminal cursor: position, color, shape and blink.

[[Return to contents]](#Contents)

## CursorCmd
```v
struct CursorCmd {
pub:
	cursor Cursor
}
```

CursorCmd applies a cursor description to the terminal.

[[Return to contents]](#Contents)

## CursorPositionMsg
```v
struct CursorPositionMsg {
pub:
	x int
	y int
}
```

CursorPositionMsg carries the terminal cursor position from a CSI 6n reply. x and y are zero-based, like Cursor, so they can be used directly with it.

[[Return to contents]](#Contents)

## DeviceAttrsMsg
```v
struct DeviceAttrsMsg {
pub:
	ids []int
}
```

DeviceAttrsMsg carries the identifiers from a CSI c device-attribute reply.

[[Return to contents]](#Contents)

## EnvCmd
```v
struct EnvCmd {
pub:
	keys []string
}
```

EnvCmd captures environment variables into an EnvMsg.

[[Return to contents]](#Contents)

## EnvMsg
```v
struct EnvMsg {
pub:
	vars map[string]string
}
```

EnvMsg carries environment variables captured by read_env.

[[Return to contents]](#Contents)

## ErrorMsg
```v
struct ErrorMsg {
pub:
	message string
}
```

ErrorMsg carries an error that a model may want to display.

[[Return to contents]](#Contents)

## EveryCmd
```v
struct EveryCmd {
pub:
	id      int
	delay   time.Duration
	produce fn (i64) Msg = unsafe { nil }
}
```

EveryCmd delivers a message on every interval.

[[Return to contents]](#Contents)

## ExecCmd
```v
struct ExecCmd {
pub:
	id   int
	path string
	args []string
}
```

ExecCmd runs a subprocess while the terminal is suspended, then delivers an ExecDoneMsg. Arguments are passed directly without a shell.

[[Return to contents]](#Contents)

## ExecDoneMsg
```v
struct ExecDoneMsg {
pub:
	id        int
	path      string
	exit_code int
	output    string
}
```

ExecDoneMsg carries the result of an exec_cmd subprocess.

[[Return to contents]](#Contents)

## FocusMsg
```v
struct FocusMsg {}
```

FocusMsg is delivered when the terminal gains focus.

[[Return to contents]](#Contents)

## ForegroundColorMsg
```v
struct ForegroundColorMsg {
pub:
	color TerminalColor
}
```

ForegroundColorMsg carries the terminal's reported foreground color.

[[Return to contents]](#Contents)

## InterruptMsg
```v
struct InterruptMsg {}
```

InterruptMsg is a quit request for interrupts (Ctrl-C / SIGINT). It is distinct from QuitMsg so models can confirm unsaved work on interrupt while quitting silently on QuitMsg.

[[Return to contents]](#Contents)

## KeyBinding
```v
struct KeyBinding {
pub:
	key         string
	modifiers   Modifiers
	description string
	cmd         Cmd
pub mut:
	enabled bool = true
}
```

KeyBinding associates a key and modifier set with a command. Disabled bindings never resolve and are hidden from help output.

[[Return to contents]](#Contents)

## KeyMap
```v
struct KeyMap {
pub mut:
	bindings []KeyBinding
}
```

KeyMap is a collection of key bindings.

[[Return to contents]](#Contents)

## bind
```v
fn (mut m KeyMap) bind(key string, modifiers Modifiers, description string, cmd Cmd)
```

bind adds a binding to the map.

[[Return to contents]](#Contents)

## resolve
```v
fn (m KeyMap) resolve(key string, modifiers Modifiers) ?Cmd
```

resolve returns the command for a key and modifier set. Disabled bindings never resolve.

[[Return to contents]](#Contents)

## resolve_msg
```v
fn (m KeyMap) resolve_msg(msg KeyMsg) ?Cmd
```

resolve_msg returns the command bound to a key message.

[[Return to contents]](#Contents)

## unbind
```v
fn (mut m KeyMap) unbind(key string, modifiers Modifiers)
```

unbind removes every binding for a key and modifier set.

[[Return to contents]](#Contents)

## set_enabled
```v
fn (mut m KeyMap) set_enabled(key string, modifiers Modifiers, enabled bool)
```

set_enabled enables or disables every binding for a key and modifier set.

[[Return to contents]](#Contents)

## help
```v
fn (m KeyMap) help() string
```

help renders the bindings as a compact list.

[[Return to contents]](#Contents)

## help_width
```v
fn (m KeyMap) help_width(width int) string
```

help_width renders enabled bindings, truncating each line to width when width is positive.

[[Return to contents]](#Contents)

## KeyMsg
```v
struct KeyMsg {
pub:
	key       string
	code      int
	modifiers Modifiers
	kind      KeyEventKind
	utf8      string
}
```

KeyMsg is delivered for a key press, release or repeat.

[[Return to contents]](#Contents)

## is_ctrl
```v
fn (m KeyMsg) is_ctrl() bool
```

is_ctrl reports whether ctrl was held for this key event.

[[Return to contents]](#Contents)

## is_shift
```v
fn (m KeyMsg) is_shift() bool
```

is_shift reports whether shift was held for this key event.

[[Return to contents]](#Contents)

## is_alt
```v
fn (m KeyMsg) is_alt() bool
```

is_alt reports whether alt was held for this key event.

[[Return to contents]](#Contents)

## is_press
```v
fn (m KeyMsg) is_press() bool
```

is_press reports whether this is a key press rather than a release.

[[Return to contents]](#Contents)

## text
```v
fn (m KeyMsg) text() string
```

text returns the printable text carried by the event, or '' for named keys such as arrows and function keys. term.ui leaves raw escape bytes or NUL in Event.utf8 for those keys; inserting them into editable widgets would corrupt their contents.

[[Return to contents]](#Contents)

## LogMsg
```v
struct LogMsg {
pub:
	path    string
	message string
}
```

LogMsg asks the runtime to append a line to a log file. File logging is useful in TUI apps where stdout is reserved for the rendered frame.

[[Return to contents]](#Contents)

## MouseMsg
```v
struct MouseMsg {
pub:
	x         int
	y         int
	button    MouseButton
	action    MouseAction
	scroll    ScrollDirection
	modifiers Modifiers
}
```

MouseMsg is delivered for mouse activity.

[[Return to contents]](#Contents)

## MsgCmd
```v
struct MsgCmd {
pub:
	msg Msg
}
```

MsgCmd delivers an already-built message.

[[Return to contents]](#Contents)

## NoCmd
```v
struct NoCmd {}
```

NoCmd asks the runtime for no follow-up work.

[[Return to contents]](#Contents)

## NoopMsg
```v
struct NoopMsg {}
```

NoopMsg is produced for input the runtime does not translate. Models can safely ignore it.

[[Return to contents]](#Contents)

## PasteEndMsg
```v
struct PasteEndMsg {}
```

PasteEndMsg marks the end of a bracketed paste.

[[Return to contents]](#Contents)

## PasteMsg
```v
struct PasteMsg {
pub:
	text string
}
```

PasteMsg carries text that arrived as a single bracketed paste.

[[Return to contents]](#Contents)

## PasteStartMsg
```v
struct PasteStartMsg {}
```

PasteStartMsg marks the start of a bracketed paste. The runtime consumes it and accumulates following key events into a single PasteMsg.

[[Return to contents]](#Contents)

## Program
```v
struct Program {
pub:
	opts ProgramOpts
pub mut:
	model Model
mut:
	ui          &tui.Context = unsafe { nil }
	queue_mutex &sync.Mutex  = unsafe { nil }
	queue       []Msg
	scheduled   []Scheduled
	renderer    ?Renderer
	next_id     int
	quitting    bool
	pasting     bool
	paste_buf   string
	// profile_override is set by ColorProfileMsg and takes precedence over
	// ProgramOpts.force_profile and environment detection.
	profile_override ?ColorProfile
}
```

Program drives a Model using term.ui for input and output.

[[Return to contents]](#Contents)

## send
```v
fn (mut p Program) send(msg Msg)
```

send queues a message for the model. It is safe to call from other threads.

[[Return to contents]](#Contents)

## process_queue
```v
fn (mut p Program) process_queue()
```

process_queue delivers all queued messages, stopping on QuitMsg.

[[Return to contents]](#Contents)

## view
```v
fn (mut p Program) view() string
```

view renders the current model state.

[[Return to contents]](#Contents)

## run
```v
fn (mut p Program) run() !
```

run sets up term.ui, schedules the init command and starts the event loop.

[[Return to contents]](#Contents)

## repaint
```v
fn (mut p Program) repaint()
```

repaint discards the diff baseline so the next frame redraws every cell.

[[Return to contents]](#Contents)

## suspend
```v
fn (mut p Program) suspend()
```

suspend leaves the alternate screen and restores the terminal cursor.

[[Return to contents]](#Contents)

## resume
```v
fn (mut p Program) resume()
```

resume re-enters the alternate screen and forces a full repaint.

[[Return to contents]](#Contents)

## release_terminal
```v
fn (mut p Program) release_terminal()
```

release_terminal leaves the alternate screen and restores the terminal cursor. It is the user-driven form of suspend for e.g. `$EDITOR` invocations; restore_terminal re-enters the program.

[[Return to contents]](#Contents)

## restore_terminal
```v
fn (mut p Program) restore_terminal()
```

restore_terminal re-enters the alternate screen after release_terminal.

[[Return to contents]](#Contents)

## ProgramOpts
```v
struct ProgramOpts {
pub:
	// alt_screen switches to the terminal alternate buffer while running.
	alt_screen bool = true
	// mouse enables mouse tracking in term.ui.
	mouse bool
	// capture_events puts the terminal into raw mode so control keys can be
	// handled by the model.
	capture_events bool = true
	// window_title is the initial terminal title.
	window_title string
	// fps is the frame rate used by term.ui. Values <= 0 fall back to 60.
	fps int = 60
	// hide_cursor hides the terminal cursor while the program runs.
	hide_cursor bool = true
	// without_renderer stops the runtime from writing view() output. Messages
	// are still processed, which is useful for headless programs and tests.
	without_renderer bool
	// out receives view() output when without_renderer is set. When absent,
	// headless output is discarded.
	out ?fn (string)
	// cancel is checked once per frame. Returning true stops the program.
	cancel ?fn () bool
	// ctx stops the program when it is cancelled.
	ctx ?context.Context
	// init_fn runs once after term.ui is initialised.
	init_fn ?fn ()
	// cleanup_fn runs once before the program restores the terminal.
	cleanup_fn ?fn ()
	// filter can drop or transform a message before it reaches the model.
	filter ?fn (Msg) ?Msg
	// force_profile overrides terminal color profile detection. It is
	// mainly useful for tests and screenshots.
	force_profile ?ColorProfile
}
```

ProgramOpts controls how a Program is built and run.

[[Return to contents]](#Contents)

## QueryCmd
```v
struct QueryCmd {
pub:
	kind QueryKind
}
```

QueryCmd writes a terminal query sequence.

[[Return to contents]](#Contents)

## QuitMsg
```v
struct QuitMsg {}
```

QuitMsg asks the runtime to stop the program.

[[Return to contents]](#Contents)

## Renderer
```v
struct Renderer {
pub mut:
	width   int
	height  int
	profile ColorProfile
mut:
	cells        []Cell
	prev         []Cell
	sync_updates bool = true
	alt_screen   bool
	has_rendered bool
	// dirty records that the grid changed since the last frame. Without it a
	// second frame() call would look like every cell was erased.
	dirty bool = true
}
```

Renderer keeps a cell grid and emits only the cells that changed since the previous frame. It is independent of term.ui so it can be tested with plain strings.

[[Return to contents]](#Contents)

## set_profile
```v
fn (mut r Renderer) set_profile(profile ColorProfile)
```

set_profile changes the color profile and forces a full repaint.

[[Return to contents]](#Contents)

## resize
```v
fn (mut r Renderer) resize(width int, height int)
```

resize changes the grid dimensions. The diff baseline is reset so the next frame redraws the whole screen.

[[Return to contents]](#Contents)

## clear
```v
fn (mut r Renderer) clear()
```

clear resets the current grid to blank cells.

[[Return to contents]](#Contents)

## set_cell
```v
fn (mut r Renderer) set_cell(x int, y int, text string, fg string, bg string, attrs u8)
```

set_cell places a string at x,y. fg and bg are SGR parameter strings (for example "31" or "38;5;42"); empty means default. attrs is a combination of the attr_* bits.

[[Return to contents]](#Contents)

## draw_text
```v
fn (mut r Renderer) draw_text(x int, y int, text string, fg string, bg string, attrs u8)
```

draw_text writes text starting at x,y. SGR color and attribute sequences in the text are parsed into cell styles; other escape sequences are ignored. Combining marks and joiners are kept with their base glyph in a single cell.

[[Return to contents]](#Contents)

## frame
```v
fn (mut r Renderer) frame() string
```

frame returns the escape sequences needed to turn the previous grid into the current one, then swaps the buffers. An unchanged frame returns ''.

[[Return to contents]](#Contents)

## enter
```v
fn (r &Renderer) enter() string
```

enter returns the sequences used when the renderer takes over the screen.

[[Return to contents]](#Contents)

## leave
```v
fn (r &Renderer) leave() string
```

leave returns the sequences used to restore the terminal.

[[Return to contents]](#Contents)

## ResumeMsg
```v
struct ResumeMsg {}
```

ResumeMsg asks the runtime to re-enter the alternate screen and repaint.

[[Return to contents]](#Contents)

## SequenceCmd
```v
struct SequenceCmd {
pub:
	cmds []Cmd
}
```

SequenceCmd runs its commands in declaration order.

[[Return to contents]](#Contents)

## SuspendMsg
```v
struct SuspendMsg {}
```

SuspendMsg asks the runtime to leave the alternate screen and restore the terminal, for example before running an interactive subprocess.

[[Return to contents]](#Contents)

## TaskProgressCmd
```v
struct TaskProgressCmd {
pub:
	state int
	value int
}
```

TaskProgressCmd writes a task progress sequence.

[[Return to contents]](#Contents)

## TaskStatus
```v
struct TaskStatus {
pub:
	state TaskState = .normal
	value int
}
```

TaskStatus is a typed view of OS-level progress. Value is a percentage and is ignored by the indeterminate and remove states.

[[Return to contents]](#Contents)

## seq
```v
fn (s TaskStatus) seq() string
```

seq returns the OSC sequence for this status.

[[Return to contents]](#Contents)

## TerminalColor
```v
struct TerminalColor {
pub:
	r u16
	g u16
	b u16
}
```

TerminalColor is a 16-bit-per-channel color reported by OSC 10/11.

[[Return to contents]](#Contents)

## rgb
```v
fn (c TerminalColor) rgb() style.Rgb
```

rgb converts a reported color to the 8-bit color used by termkit.style.

[[Return to contents]](#Contents)

## is_dark
```v
fn (c TerminalColor) is_dark() bool
```

is_dark reports whether the reported color is closer to black than white. It uses the usual perceived-luminance weights rather than a plain average.

[[Return to contents]](#Contents)

## TickCmd
```v
struct TickCmd {
pub:
	id      int
	delay   time.Duration
	produce fn (i64) Msg = unsafe { nil }
}
```

TickCmd delivers a message once after a delay.

[[Return to contents]](#Contents)

## TickMsg
```v
struct TickMsg {
pub:
	id int
	at i64
}
```

TickMsg is delivered by a tick or every command.

[[Return to contents]](#Contents)

## TitleMsg
```v
struct TitleMsg {
pub:
	title string
}
```

TitleMsg asks the runtime to change the terminal window title.

[[Return to contents]](#Contents)

## WindowSizeMsg
```v
struct WindowSizeMsg {
pub:
	width  int
	height int
}
```

WindowSizeMsg is delivered when the terminal is resized.

[[Return to contents]](#Contents)

## WriteLineMsg
```v
struct WriteLineMsg {
pub:
	text string
}
```

WriteLineMsg asks the runtime to write a line outside the rendered frame.

[[Return to contents]](#Contents)

#### Powered by vdoc.
