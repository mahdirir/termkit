module style

import term

fn test_border_sides_colors() {
	s := Style{
		border:       .single
		border_sides: BorderSides{
			top:    '31'
			right:  '32'
			bottom: '33'
			left:   '34'
		}
	}
	out := s.render('x')
	assert out.contains('\x1b[31m┌')
	assert out.contains('\x1b[34m│')
	assert out.contains('\x1b[32m│')
	assert out.contains('\x1b[33m└')
}

fn test_border_sides_fall_back_to_border_fg() {
	s := Style{
		border:       .single
		border_fg:    '35'
		border_sides: BorderSides{ top: '31' }
	}
	out := s.render('x')
	assert out.contains('\x1b[31m┌')
	assert out.contains('\x1b[35m│')
}

fn test_border_gradient_blend() {
	s := Style{
		border:          .single
		width:           8
		border_gradient: BorderGradient{
			from:     rgb(255, 0, 0)
			to:       rgb(0, 0, 255)
			vertical: false
		}
	}
	out := s.render('hi')
	assert out.contains('\x1b[38;2;255;0;0m')
	assert out.contains('\x1b[38;2;0;0;255m')
	assert out.contains('\x1b[38;2;255;0;0m┌')
	assert out.contains('\x1b[38;2;0;0;255m┐')
	assert out.contains('\x1b[38;2;0;0;255m┘')
	// The gradient replaces flat border colors rather than stacking on them.
	assert !out.contains('\x1b[31m')
}

fn test_hidden_border_preserves_layout_without_painting() {
	framed := Style{ border: .single, width: 8 }.render('x')
	hidden := Style{ border: .hidden, width: 8 }.render('x')
	assert framed.split('\n').len == hidden.split('\n').len
	assert term.printable_len(hidden.split('\n')[0]) == 8
	assert term.printable_len(hidden.split('\n')[1]) == 8
	assert hidden.contains(' ')

	colored := Style{ border: .hidden, border_fg: '31' }.render('x')
	assert !colored.contains('\x1b[31m')
}

fn test_tab_width_expands_on_render() {
	assert expand_tabs('a\tb', 3) == 'a   b'
	assert expand_tabs('a\tb', 0) == 'a\tb'
	out := Style{ tab_width: 2 }.render('a\tb')
	assert out.contains('a  b')
}

fn test_inherit_border_extras() {
	base := Style{
		fg:              '31'
		tab_width:       4
		border_fg:       '32'
		border_sides:    BorderSides{ top: '33' }
		border_gradient: BorderGradient{ from: rgb(0, 0, 0), to: rgb(255, 255, 255) }
	}
	got := Style{ bg: '40' }.inherit(base)
	assert got.fg == '31'
	assert got.bg == '40'
	assert got.tab_width == 4
	assert got.border_fg == '32'
	if sides := got.border_sides {
		assert sides.top == '33'
	} else {
		assert false
	}
	if grad := got.border_gradient {
		assert grad.vertical
	} else {
		assert false
	}
}
