module pretty

import term

// ListOptions controls static list rendering.
pub struct ListOptions {
pub:
	// bullet is prefixed to every item. It defaults to '-' when empty.
	bullet string
	// indent is the number of spaces before the bullet.
	indent int
	// numbered renders "1. item" instead of a bullet.
	numbered bool
}

// list renders a static list, one item per line. Embedded newlines in an item
// are indented to line up with the first line.
pub fn list(items []string, opts ListOptions) string {
	if items.len == 0 {
		return ''
	}
	bullet := if opts.bullet == '' { '-' } else { opts.bullet }
	pad := if opts.indent > 0 { ' '.repeat(opts.indent) } else { '' }
	mut out := []string{}
	for i, item in items {
		prefix := if opts.numbered { '${i + 1}.' } else { bullet }
		lines := item.split('\n')
		out << pad + prefix + ' ' + lines[0]
		continuation := pad + ' '.repeat(term.printable_len(prefix) + 1)
		for line in lines[1..] {
			out << continuation + line
		}
	}
	return out.join('\n')
}

// Node is one node of a static tree.
pub struct Node {
pub:
	label    string
	children []Node
}

// node builds a Node with the given children.
pub fn node(label string, children ...Node) Node {
	return Node{ label: label, children: children }
}

// TreeOptions controls static tree rendering.
pub struct TreeOptions {
pub:
	// ascii uses ASCII connectors instead of box-drawing characters.
	ascii bool
}

// tree renders a static tree with branch connectors. The root has no prefix,
// which keeps the output stable when it is embedded in a larger block.
pub fn tree(root Node, opts TreeOptions) string {
	mut out := [root.label]
	render_children(root.children, '', mut out, opts)
	return out.join('\n')
}

fn render_children(children []Node, prefix string, mut out []string, opts TreeOptions) {
	for i, child in children {
		last := i == children.len - 1
		branch, continuation := if opts.ascii {
			if last { '`-- ', '    ' } else { '|-- ', '|   ' }
		} else {
			if last { '└── ', '    ' } else { '├── ', '│   ' }
		}
		out << prefix + branch + child.label
		render_children(child.children, prefix + continuation, mut out, opts)
	}
}
