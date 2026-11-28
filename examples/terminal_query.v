module main

import termkit
import termkit.pretty
import termkit.style

struct Model {
mut:
	dark bool   = true
	last string = 'waiting for terminal'
}

fn (mut m Model) init() termkit.Cmd {
	return termkit.batch(termkit.query_terminal(.bg_color), termkit.query_terminal(.fg_color))
}

fn (mut m Model) update(msg termkit.Msg) (termkit.Model, termkit.Cmd) {
	match msg {
		termkit.BackgroundColorMsg {
			m.dark = msg.color.is_dark()
			m.last = 'background reply'
		}
		termkit.ForegroundColorMsg {
			m.last = 'foreground reply'
		}
		termkit.KeyMsg {
			if msg.key == 'q' {
				return m, termkit.quit()
			}
		}
		else {}
	}
	return m, termkit.no_cmd
}

fn (mut m Model) view() string {
	// Pick the variant that contrasts with the reported background.
	scheme := style.ColorScheme{
		light: style.rgb(20, 20, 20)
		dark:  style.rgb(230, 230, 230)
	}
	fg := scheme.resolve(m.dark)
	tree := pretty.tree(pretty.node('adaptive theme', pretty.node(m.last, pretty.node('q to quit'))),
		pretty.TreeOptions{})
	return style.Style{
		fg:     fg.fg()
		border: .single
		title:  'terminal queries'
	}.render(tree)
}

fn main() {
	mut program := termkit.new_program(&Model{}, termkit.ProgramOpts{})
	program.run() or { panic(err) }
}
