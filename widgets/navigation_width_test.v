module widgets

import term
import termkit
import termkit.style

fn test_table_measures_display_width_not_runes() {
	mut t := Table{}
	t.set_data(['name'], [['日本']])
	// Two runes, four terminal cells.
	assert t.widths[0] == 4, 'width ${t.widths[0]}'
}

fn test_table_page_keys_move_by_height() {
	mut t := Table{ height: 2 }
	t.set_data(['n'], [['0'], ['1'], ['2'], ['3'], ['4']])
	t.update(termkit.KeyMsg{ key: termkit.key_page_down })
	assert t.selected == 2, '${t.selected}'
	t.update(termkit.KeyMsg{ key: termkit.key_end })
	assert t.selected == 4, '${t.selected}'
	t.update(termkit.KeyMsg{ key: termkit.key_home })
	assert t.selected == 0, '${t.selected}'
	t.update(termkit.KeyMsg{ key: termkit.key_page_up })
	assert t.selected == 0, '${t.selected}'
}

fn test_table_truncates_rows_to_its_width() {
	mut t := Table{ width: 20 }
	t.set_data(['a very long header', 'b'], [['0123456789', '0123456789']])
	for line in t.view().split_into_lines() {
		w := term.printable_len(line)
		assert w <= 20, '${w}: ${line}'
	}
}

fn test_list_page_keys_move_by_height() {
	mut l := List{ height: 2 }
	l.set_items(['0', '1', '2', '3', '4'])
	l.update(termkit.KeyMsg{ key: termkit.key_page_down })
	assert l.selected == 2, '${l.selected}'
	l.update(termkit.KeyMsg{ key: termkit.key_end })
	assert l.selected == 4, '${l.selected}'
	l.update(termkit.KeyMsg{ key: termkit.key_home })
	assert l.selected == 0, '${l.selected}'
	l.update(termkit.KeyMsg{ key: termkit.key_page_up })
	assert l.selected == 0, '${l.selected}'
}

fn test_list_style_fn_styles_each_row() {
	mut l := List{ height: 2 }
	l.style_fn = fn (index int, selected bool) style.Style {
		if selected {
			return style.Style{ fg: '31' }
		}
		return style.Style{}
	}
	l.set_items(['a', 'b'])
	view := l.view()
	assert view.contains('\x1b[31m'), view
}

fn test_table_set_width_remeasures_without_replacing_data() {
	mut t := Table{}
	t.set_data(['a', 'b'], [['0123456789', '0123456789']])
	full := t.widths[0]
	assert full == 10, '${full}'
	t.set_width(20)
	assert t.widths[0] < full, '${t.widths}'
	line := t.view().split_into_lines()[0]
	assert term.printable_len(line) <= 20, '${line}'
}

fn test_help_aligns_wide_keys_by_display_width() {
	h := Help{
		bindings: [
			Binding{ key: '日本', description: 'wide' },
			Binding{ key: 'x', description: 'narrow' },
		]
	}
	lines := h.view().split_into_lines()
	assert lines[0] == '日本  wide', lines[0]
	assert lines[1] == 'x     narrow', lines[1]
}
