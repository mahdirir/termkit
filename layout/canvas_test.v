module layout

fn test_compositor_layers_and_hit_testing() {
	mut c := Compositor{ width: 6, height: 3 }
	c.add_layer(Layer{ id: 'bg', content: '######\n######\n######', x: 0, y: 0, z: 0 })
	c.add_layer(Layer{ id: 'fg', content: 'HI', x: 1, y: 1, z: 1 })
	assert c.layer_count() == 2
	lines := c.render().split('\n')
	assert lines.len == 3
	assert lines[0] == '######'
	assert lines[1].contains('HI')
	assert c.hit(1, 1) == 'fg'
	assert c.hit(5, 2) == 'bg'
	assert c.hit(6, 1) == ''
	assert c.hit(-1, 1) == ''
}

fn test_compositor_z_order_independent_of_insertion() {
	mut c := Compositor{ width: 3, height: 1 }
	c.add_layer(Layer{ id: 'top', content: 'T', x: 1, y: 0, z: 5 })
	c.add_layer(Layer{ id: 'bottom', content: 'ABC', x: 0, y: 0, z: 0 })
	assert c.render() == 'ATC'
	assert c.hit(1, 0) == 'top'
}

fn test_compositor_spaces_are_transparent() {
	mut c := Compositor{ width: 3, height: 1 }
	c.add_layer(Layer{ id: 'left', content: 'A', x: 0, y: 0, z: 0 })
	c.add_layer(Layer{ id: 'right', content: '  X', x: 0, y: 0, z: 1 })
	assert c.render() == 'A X'
	assert c.hit(1, 0) == ''
	assert c.hit(2, 0) == 'right'
	c.clear_layers()
	assert c.layer_count() == 0
	assert c.render() == '   '
}

fn test_compositor_clips_to_canvas() {
	mut c := Compositor{ width: 2, height: 2 }
	c.add_layer(Layer{ id: 'wide', content: 'ABCD\nEFGH', x: -1, y: -1, z: 0 })
	assert c.render() == 'FG\n  '
}
