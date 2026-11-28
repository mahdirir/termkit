# module layout


## Contents
- [block_height](#block_height)
- [block_size](#block_size)
- [block_width](#block_width)
- [hstack](#hstack)
- [intersect](#intersect)
- [join](#join)
- [place](#place)
- [place_full](#place_full)
- [position](#position)
- [split_at](#split_at)
- [vstack](#vstack)
- [Align.from](#Align.from)
- [Align](#Align)
- [Compositor](#Compositor)
  - [add_layer](#add_layer)
  - [clear_layers](#clear_layers)
  - [layer_count](#layer_count)
  - [render](#render)
  - [hit](#hit)
- [Layer](#Layer)
- [Position](#Position)
  - [at](#at)
- [Rect](#Rect)
  - [right](#right)
  - [bottom](#bottom)
  - [contains](#contains)
  - [inset](#inset)
- [Size](#Size)

## block_height
```v
fn block_height(text string) int
```

block_height returns the number of lines in text.

[[Return to contents]](#Contents)

## block_size
```v
fn block_size(text string) Size
```

block_size returns the visible width and line count of text.

[[Return to contents]](#Contents)

## block_width
```v
fn block_width(text string) int
```

block_width returns the visible width of the widest line in text.

[[Return to contents]](#Contents)

## hstack
```v
fn hstack(rects []Rect) Rect
```

hstack lays rectangles out left to right. A rectangle's x may place a gap after the previous rectangle; a smaller x is treated as zero gap.

[[Return to contents]](#Contents)

## intersect
```v
fn intersect(a Rect, b Rect) ?Rect
```

intersect returns the overlapping part of two rectangles.

[[Return to contents]](#Contents)

## join
```v
fn join(rects []Rect) Rect
```

join returns the smallest rectangle containing all given rectangles.

[[Return to contents]](#Contents)

## place
```v
fn place(outer Rect, size Size, align Align) Rect
```

place positions size inside outer using the given horizontal alignment and vertical centering.

[[Return to contents]](#Contents)

## place_full
```v
fn place_full(outer Rect, size Size, halign Align, valign Align) Rect
```

place_full positions size inside outer using horizontal and vertical alignment, clamping the result to outer.

[[Return to contents]](#Contents)

## position
```v
fn position(v f32) Position
```

position clamps v into a valid Position.

[[Return to contents]](#Contents)

## split_at
```v
fn split_at(total int, pos Position) (int, int)
```

split_at divides total cells proportionally: the left part gets pos.at(total, 0) cells and the right part gets the rest.

[[Return to contents]](#Contents)

## vstack
```v
fn vstack(rects []Rect) Rect
```

vstack lays rectangles out top to bottom. A rectangle's y may place a gap after the previous rectangle; a smaller y is treated as zero gap.

[[Return to contents]](#Contents)

## Align.from
```v
fn Align.from[W](input W) !Align
```

from returns the `Align` value of an integer or of a field name, or an error if there is none.

[[Return to contents]](#Contents)

## Align
```v
enum Align {
	start
	center
	end
}
```

Align controls placement along an axis.

[[Return to contents]](#Contents)

## Compositor
```v
struct Compositor {
pub mut:
	width  int
	height int
mut:
	layers []Layer
}
```

Compositor stacks layers into a single block and hit-tests coordinates.

[[Return to contents]](#Contents)

## add_layer
```v
fn (mut c Compositor) add_layer(layer Layer)
```

add_layer stacks a layer on the canvas.

[[Return to contents]](#Contents)

## clear_layers
```v
fn (mut c Compositor) clear_layers()
```

clear_layers removes every layer.

[[Return to contents]](#Contents)

## layer_count
```v
fn (c Compositor) layer_count() int
```

layer_count returns the number of stacked layers.

[[Return to contents]](#Contents)

## render
```v
fn (c Compositor) render() string
```

render composites the layers into a width x height block. Later and higher layers cover earlier ones; spaces never overwrite.

[[Return to contents]](#Contents)

## hit
```v
fn (c Compositor) hit(x int, y int) string
```

hit returns the id of the topmost layer covering x, y, or '' when the cell is empty or outside the canvas.

[[Return to contents]](#Contents)

## Layer
```v
struct Layer {
pub:
	id      string
	content string
	x       int
	y       int
	z       int
}
```

Layer is one stacked block of text on a canvas. Higher z draws on top; spaces are transparent and never overwrite cells below.

[[Return to contents]](#Contents)

## Position
```v
struct Position {
pub:
	value f32
}
```

Position is a proportional placement in [0, 1]: 0 is start, 0.5 is center and 1 is end. Intermediate values split proportionally.

[[Return to contents]](#Contents)

## at
```v
fn (p Position) at(total int, size int) int
```

at returns the offset of a size-wide object inside total cells.

[[Return to contents]](#Contents)

## Rect
```v
struct Rect {
pub:
	x      int
	y      int
	width  int
	height int
}
```

Rect is a rectangle in cell coordinates.

[[Return to contents]](#Contents)

## right
```v
fn (r Rect) right() int
```

right returns the column just past the rectangle.

[[Return to contents]](#Contents)

## bottom
```v
fn (r Rect) bottom() int
```

bottom returns the row just past the rectangle.

[[Return to contents]](#Contents)

## contains
```v
fn (r Rect) contains(x int, y int) bool
```

contains reports whether x,y falls inside the rectangle.

[[Return to contents]](#Contents)

## inset
```v
fn (r Rect) inset(n int) Rect
```

inset shrinks the rectangle by n cells on every side.

[[Return to contents]](#Contents)

## Size
```v
struct Size {
pub:
	width  int
	height int
}
```

Size is a width/height pair.

[[Return to contents]](#Contents)

#### Powered by vdoc.
