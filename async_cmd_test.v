module termkit

import time

// AsyncValue is a custom message produced on a worker thread.
struct AsyncValue {
	value int
}

struct AsyncModel {
mut:
	got int
}

fn (mut m AsyncModel) init() Cmd {
	return no_cmd
}

fn (mut m AsyncModel) update(msg Msg) (Model, Cmd) {
	match msg {
		AsyncValue {
			m.got = msg.value
		}
		else {}
	}
	return m, no_cmd
}

fn (mut m AsyncModel) view() string {
	return '${m.got}'
}

fn produce_async_value() Msg {
	return AsyncValue{ value: 7 }
}

fn test_async_cmd_delivers_its_message() {
	mut m := &AsyncModel{}
	mut p := new_program(m, ProgramOpts{ without_renderer: true })
	p.dispatch(async_cmd(produce_async_value))
	mut seen := 0
	for _ in 0 .. 500 {
		p.drain_async()
		p.process_queue()
		seen = m.got
		if seen == 7 {
			break
		}
		time.sleep(2 * time.millisecond)
	}
	assert seen == 7, '${seen}'
}
