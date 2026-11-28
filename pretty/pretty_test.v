module pretty

fn test_list_empty() {
	assert list([]string{}, ListOptions{}) == ''
}

fn test_list_bullets_numbering_and_indent() {
	assert list(['one', 'two'], ListOptions{}) == '- one\n- two'
	assert list(['a', 'b'], ListOptions{ numbered: true }) == '1. a\n2. b'
	assert list(['x'], ListOptions{ bullet: '*', indent: 2 }) == '  * x'
}

fn test_list_multiline_items_align() {
	out := list(['first\nsecond'], ListOptions{})
	assert out == '- first\n  second'
	// A multibyte bullet still occupies one display cell.
	unicode := list(['a\nb'], ListOptions{ bullet: '•' })
	assert unicode == '• a\n  b'
}

fn test_tree_unicode_and_ascii() {
	root := node('root', node('a', node('a1'), node('a2')), node('b'))
	assert tree(root, TreeOptions{}) == 'root\n├── a\n│   ├── a1\n│   └── a2\n└── b'
	assert tree(root, TreeOptions{ ascii: true }) == 'root\n|-- a\n|   |-- a1\n|   `-- a2\n`-- b'
}

fn test_tree_leaf() {
	assert tree(node('only'), TreeOptions{}) == 'only'
}
