module termkit

import os
import term.ui as tui

struct ProfileModel {}

fn (mut m ProfileModel) init() Cmd {
	return no_cmd
}

fn (mut m ProfileModel) update(_ Msg) (Model, Cmd) {
	return m, no_cmd
}

fn (mut m ProfileModel) view() string {
	return 'profile-model'
}

struct ChangingModel {
mut:
	text string = 'hello'
}

fn (mut m ChangingModel) init() Cmd {
	return no_cmd
}

fn (mut m ChangingModel) update(_ Msg) (Model, Cmd) {
	return m, no_cmd
}

fn (mut m ChangingModel) view() string {
	return m.text
}

struct EnvModel {
mut:
	vars map[string]string
}

fn (mut m EnvModel) init() Cmd {
	return no_cmd
}

fn (mut m EnvModel) update(msg Msg) (Model, Cmd) {
	match msg {
		EnvMsg {
			m.vars = msg.vars
		}
		else {}
	}
	return m, no_cmd
}

fn (mut m EnvModel) view() string {
	return 'env-model'
}

fn test_query_sequences() {
	assert terminal_query(.device_attrs) == '\x1b[c'
	assert terminal_query(.bg_color) == '\x1b]11;?\x1b\\'
	assert terminal_query(.fg_color) == '\x1b]10;?\x1b\\'
	assert terminal_query(.cursor_pos) == '\x1b[6n'
	assert terminal_query(.clipboard_read) == '\x1b]52;c;?\x1b\\'
}

fn test_parse_color_report_both_oscs_and_terminators() {
	bg := parse_color_report('\x1b]11;rgb:ffff/ffff/ffff\x1b\\') or {
		assert false
		return
	}
	assert bg.r == 0xffff
	assert bg.g == 0xffff
	assert bg.b == 0xffff
	assert !bg.is_dark()

	fg := parse_color_report('\x1b]10;rgb:0000/0000/0000\x07') or {
		assert false
		return
	}
	assert fg.is_dark()
	assert fg.rgb().r == 0

	match parse_color_report('\x1b]11;rgb:zzzz/0000/0000\x1b\\') {
		none {}
		else {
			assert false
		}
	}
	// A partial OSC payload must never be decoded as a color report.
	match parse_color_report('\x1b]11;rgb:0000/0000/0000') {
		none {}
		else {
			assert false
		}
	}
}

fn test_parse_cursor_position() {
	pos := parse_cursor_position('\x1b[24;80R') or {
		assert false
		return
	}
	assert pos.x == 79
	assert pos.y == 23

	match parse_cursor_position('\x1b[0;1R') {
		none {}
		else {
			assert false
		}
	}
}

fn test_parse_device_attrs() {
	attrs := parse_device_attrs('\x1b[?1;2;7c') or {
		assert false
		return
	}
	assert attrs.ids.len == 3
	assert attrs.ids[0] == 1
	assert attrs.ids[2] == 7

	match parse_device_attrs('\x1b[?1;xc') {
		none {}
		else {
			assert false
		}
	}
}

fn test_parse_clipboard_reply() {
	text := parse_clipboard_reply('\x1b]52;c;aGVsbG8=\x1b\\') or {
		assert false
		return
	}
	assert text == 'hello'
}

fn test_modified_f3_is_not_swallowed_without_query() {
	msg := msg_from_event(&tui.Event{
		typ:  .key_down
		code: .f3
		utf8: '\x1b[1;2R'
	})
	match msg {
		KeyMsg {
			assert msg.key == 'f3'
		}
		else {
			assert false
		}
	}
	// Ordinary printable input keeps going through key decoding.
	plain := msg_from_event(&tui.Event{ typ: .key_down, code: .a, utf8: 'a' })
	match plain {
		KeyMsg {
			assert plain.key == 'a'
		}
		else {
			assert false
		}
	}
}

fn test_cursor_report_decoded_after_query() {
	mut p := new_program(&ProfileModel{}, ProgramOpts{ without_renderer: true })
	p.dispatch(query_terminal(.cursor_pos))
	assert p.collect_report(&tui.Event{
		typ:  .key_down
		code: .f3
		utf8: '\x1b[12;5R'
	})
	msg := p.take_msg() or {
		assert false
		return
	}
	match msg {
		CursorPositionMsg {
			assert msg.x == 4
			assert msg.y == 11
		}
		else {
			assert false
		}
	}
}

fn test_fragmented_osc_reply_is_reassembled() {
	mut p := new_program(&ProfileModel{}, ProgramOpts{ without_renderer: true })
	p.dispatch(query_terminal(.bg_color))
	// term.ui stops at the first letter of `rgb:` on Unix.
	assert p.collect_report(&tui.Event{ typ: .key_down, utf8: '\x1b]11;r' })
	assert p.collect_report(&tui.Event{ typ: .key_down, utf8: 'gb:' })
	assert p.collect_report(&tui.Event{ typ: .key_down, utf8: '0000/0000/0000' })
	assert p.collect_report(&tui.Event{ typ: .key_down, utf8: '\x1b\\' })
	msg := p.take_msg() or {
		assert false
		return
	}
	match msg {
		BackgroundColorMsg {
			assert msg.color.is_dark()
		}
		else {
			assert false
		}
	}
}

fn test_report_window_drops_unrelated_input() {
	mut p := new_program(&ProfileModel{}, ProgramOpts{ without_renderer: true })
	p.dispatch(query_terminal(.bg_color))
	assert !p.collect_report(&tui.Event{ typ: .key_down, code: .q, utf8: 'q' })
	match p.pending_report {
		none {}
		else {
			assert false
		}
	}
	// The key still reaches the model through the normal path.
	match msg_from_event(&tui.Event{ typ: .key_down, code: .q, utf8: 'q' }) {
		KeyMsg {
			assert true
		}
		else {
			assert false
		}
	}
}

fn test_grouped_osc_fragments_with_terminators() {
	for terminator in ['\x1b\\', '\x07'] {
		mut p := new_program(&ProfileModel{}, ProgramOpts{ without_renderer: true })
		p.dispatch(query_terminal(.bg_color))
		assert p.collect_report(&tui.Event{ typ: .key_down, utf8: '\x1b]11;r' })
		assert p.collect_report(&tui.Event{
			typ:  .key_down
			utf8: 'gb:0000/0000/0000' + terminator
		})
		msg := p.take_msg() or {
			assert false
			return
		}
		match msg {
			BackgroundColorMsg {
				assert msg.color.is_dark()
			}
			else {
				assert false
			}
		}
	}
}

fn test_cursor_query_keeps_arrow_keys_and_resizes() {
	mut p := new_program(&ProfileModel{}, ProgramOpts{ without_renderer: true })
	p.dispatch(query_terminal(.cursor_pos))
	assert !p.collect_report(&tui.Event{
		typ:  .key_down
		code: .up
		utf8: '\x1b[A'
	})
	match msg_from_event(&tui.Event{ typ: .key_down, code: .up, utf8: '\x1b[A' }) {
		KeyMsg {
			assert true
		}
		else {
			assert false
		}
	}

	mut resize_program := new_program(&ProfileModel{}, ProgramOpts{ without_renderer: true })
	resize_program.dispatch(query_terminal(.bg_color))
	assert !resize_program.collect_report(&tui.Event{ typ: .resized, width: 80, height: 24 })
	if kind := resize_program.pending_report {
		assert kind == .bg_color
	} else {
		assert false
	}
}

fn test_wrong_report_kind_aborts_query() {
	mut p := new_program(&ProfileModel{}, ProgramOpts{ without_renderer: true })
	p.dispatch(query_terminal(.bg_color))
	assert !p.collect_report(&tui.Event{
		typ:  .key_down
		utf8: '\x1b]52;c;aGk=\x1b\\'
	})
	match p.pending_report {
		none {}
		else {
			assert false
		}
	}
}

fn test_color_profile_msg_updates_renderer() {
	mut p := new_program(&ProfileModel{}, ProgramOpts{ without_renderer: true })
	p.renderer = new_renderer(4, 2, .truecolor)
	p.dispatch(set_color_profile(.ascii))
	p.process_queue()
	if profile := p.profile_override {
		assert profile == .ascii
	} else {
		assert false
	}
	if r := p.renderer {
		assert r.profile == .ascii
		assert r.dirty
		assert r.force_full
	} else {
		assert false
	}
	// The profile change is runtime-only; it does not reach the model.
	assert p.view() == 'profile-model'
}

fn test_profile_change_forces_cell_repaint() {
	mut p := new_program(&ProfileModel{}, ProgramOpts{ without_renderer: true })
	p.renderer = new_renderer(8, 1, .truecolor)
	assert p.draw_frame(.truecolor, 8, 1) != ''
	p.dispatch(set_color_profile(.ansi))
	p.process_queue()
	// The view is unchanged, but the new profile needs fresh color codes.
	assert p.draw_frame(.ansi, 8, 1) != ''
}

fn test_profile_change_keeps_erase_runs() {
	mut model := &ChangingModel{}
	mut p := new_program(model, ProgramOpts{ without_renderer: true })
	p.renderer = new_renderer(8, 1, .truecolor)
	assert p.draw_frame(.truecolor, 8, 1).contains('hello')
	p.dispatch(set_color_profile(.ansi))
	p.process_queue()
	model.text = 'a'
	out := p.draw_frame(.ansi, 8, 1)
	assert out.contains('a')
	assert out.contains('    ')
}

fn test_osc52_and_cursor_sequences() {
	assert osc52_encode('hi') == '\x1b]52;c;aGk=\x1b\\'
	cursor := Cursor{ x: 2, y: 3, shape: .bar, color: '#ffffff', blink: true }
	seq := cursor_sequences(cursor)
	assert seq.starts_with('\x1b[4;3H')
	assert seq.contains('\x1b[5 q')
	assert seq.contains('\x1b]12;#ffffff\x1b\\')
	steady := cursor_sequences(Cursor{ x: 0, y: 0, shape: .underline })
	assert steady.contains('\x1b[4 q')
	assert !steady.contains('\x1b]12;')
}

fn test_read_env_delivers_env_msg() {
	os.setenv('TERMKIT_TEST_VALUE', 'from-env', true)
	model := &EnvModel{}
	mut p := new_program(model, ProgramOpts{ without_renderer: true })
	p.dispatch(read_env(['TERMKIT_TEST_VALUE']))
	p.process_queue()
	assert model.vars['TERMKIT_TEST_VALUE'] == 'from-env'
}

fn test_typed_task_status() {
	status := TaskStatus{ state: .normal, value: 42 }
	assert status.seq() == '\x1b]9;4;1;42\x1b\\'
	assert (TaskStatus{ state: .paused }).seq() == '\x1b]9;4;4;0\x1b\\'
	assert task_progress_seq(-1, 200) == '\x1b]9;4;0;100\x1b\\'
	assert task_progress_seq(9, -5) == '\x1b]9;4;4;0\x1b\\'
}
