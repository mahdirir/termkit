# module pretty


## Contents
- [list](#list)
- [node](#node)
- [tree](#tree)
- [ListOptions](#ListOptions)
- [Node](#Node)
- [TreeOptions](#TreeOptions)

## list
```v
fn list(items []string, opts ListOptions) string
```

list renders a static list, one item per line. Embedded newlines in an item are indented to line up with the first line.

[[Return to contents]](#Contents)

## node
```v
fn node(label string, children ...Node) Node
```

node builds a Node with the given children.

[[Return to contents]](#Contents)

## tree
```v
fn tree(root Node, opts TreeOptions) string
```

tree renders a static tree with branch connectors. The root has no prefix, which keeps the output stable when it is embedded in a larger block.

[[Return to contents]](#Contents)

## ListOptions
```v
struct ListOptions {
pub:
	// bullet is prefixed to every item. It defaults to '-' when empty.
	bullet string
	// indent is the number of spaces before the bullet.
	indent int
	// numbered renders "1. item" instead of a bullet.
	numbered bool
}
```

ListOptions controls static list rendering.

[[Return to contents]](#Contents)

## Node
```v
struct Node {
pub:
	label    string
	children []Node
}
```

Node is one node of a static tree.

[[Return to contents]](#Contents)

## TreeOptions
```v
struct TreeOptions {
pub:
	// ascii uses ASCII connectors instead of box-drawing characters.
	ascii bool
}
```

TreeOptions controls static tree rendering.

[[Return to contents]](#Contents)

#### Powered by vdoc.
