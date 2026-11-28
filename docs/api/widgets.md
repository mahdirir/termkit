# module widgets


## Contents
- [new_filepicker](#new_filepicker)
- [new_focus_group](#new_focus_group)
- [new_timer](#new_timer)
- [spinner_preset](#spinner_preset)
- [PaginatorStyle.from](#PaginatorStyle.from)
- [Focusable](#Focusable)
- [PaginatorStyle](#PaginatorStyle)
- [Binding](#Binding)
- [Confirm](#Confirm)
  - [focus](#focus)
  - [blur](#blur)
  - [is_focused](#is_focused)
  - [update](#update)
  - [view](#view)
- [Cursor](#Cursor)
  - [update](#update)
  - [view](#view)
- [FilePicker](#FilePicker)
  - [reload](#reload)
  - [focus](#focus)
  - [blur](#blur)
  - [is_focused](#is_focused)
  - [selection](#selection)
  - [update](#update)
  - [view](#view)
- [FocusGroup](#FocusGroup)
  - [add](#add)
  - [active_widget](#active_widget)
  - [focus_next](#focus_next)
  - [focus_prev](#focus_prev)
  - [focus_index](#focus_index)
  - [update](#update)
  - [view](#view)
- [Help](#Help)
  - [view](#view)
- [List](#List)
  - [set_status](#set_status)
  - [clear_status](#clear_status)
  - [match_count](#match_count)
  - [set_items](#set_items)
  - [toggle](#toggle)
  - [selected_items](#selected_items)
  - [is_focused](#is_focused)
  - [selected_item](#selected_item)
  - [update](#update)
  - [view](#view)
- [Paginator](#Paginator)
  - [set_total](#set_total)
  - [start](#start)
  - [end](#end)
  - [update](#update)
  - [view](#view)
- [Progress](#Progress)
  - [set](#set)
  - [view_at](#view_at)
  - [view](#view)
- [Spinner](#Spinner)
  - [set_preset](#set_preset)
  - [update](#update)
  - [view](#view)
- [Stopwatch](#Stopwatch)
  - [start](#start)
  - [stop](#stop)
  - [reset](#reset)
  - [update](#update)
  - [view](#view)
- [Table](#Table)
  - [set_data](#set_data)
  - [update](#update)
  - [view](#view)
- [Tabs](#Tabs)
  - [set_tabs](#set_tabs)
  - [select](#select)
  - [active_name](#active_name)
  - [update](#update)
  - [view](#view)
- [TextArea](#TextArea)
  - [focus](#focus)
  - [blur](#blur)
  - [is_focused](#is_focused)
  - [set_text](#set_text)
  - [text](#text)
  - [update](#update)
  - [view](#view)
- [TextInput](#TextInput)
  - [validation_error](#validation_error)
  - [is_valid](#is_valid)
  - [suggest](#suggest)
  - [complete](#complete)
  - [focus](#focus)
  - [blur](#blur)
  - [is_focused](#is_focused)
  - [update](#update)
  - [view](#view)
- [Timer](#Timer)
  - [start](#start)
  - [stop](#stop)
  - [done](#done)
  - [update](#update)
  - [view](#view)
- [Tree](#Tree)
  - [set_nodes](#set_nodes)
  - [add_node](#add_node)
  - [selected_label](#selected_label)
  - [update](#update)
  - [view](#view)
- [TreeNode](#TreeNode)
- [Viewport](#Viewport)
  - [set_content](#set_content)
  - [line_count](#line_count)
  - [scroll_percent](#scroll_percent)
  - [find](#find)
  - [find_next](#find_next)
  - [update](#update)
  - [view](#view)

## new_filepicker
```v
fn new_filepicker(path string) !FilePicker
```

new_filepicker creates a picker for path, loading its entries.

[[Return to contents]](#Contents)

## new_focus_group
```v
fn new_focus_group() FocusGroup
```

new_focus_group creates an empty group.

[[Return to contents]](#Contents)

## new_timer
```v
fn new_timer(d time.Duration) Timer
```

new_timer creates a stopped timer for d.

[[Return to contents]](#Contents)

## spinner_preset
```v
fn spinner_preset(name string) []string
```

spinner_preset returns the frames for a named animation. Unknown names return the default dots.

[[Return to contents]](#Contents)

## PaginatorStyle.from
```v
fn PaginatorStyle.from[W](input W) !PaginatorStyle
```

from returns the `PaginatorStyle` value of an integer or of a field name, or an error if there is none.

[[Return to contents]](#Contents)

## Focusable
```v
interface Focusable {
mut:
	update(termkit.Msg)
	view() string
	focus()
	blur()
	is_focused() bool
}
```

Focusable is a widget that can own keyboard focus.

[[Return to contents]](#Contents)

## PaginatorStyle
```v
enum PaginatorStyle {
	arabic
	dots
}
```

PaginatorStyle selects the page indicator rendering.

[[Return to contents]](#Contents)

## Binding
```v
struct Binding {
pub:
	key         string
	description string
pub mut:
	enabled bool = true
}
```

Binding associates a key with a short description. Disabled bindings are hidden from the help view.

[[Return to contents]](#Contents)

## Confirm
```v
struct Confirm {
pub mut:
	prompt   string = 'Are you sure?'
	value    bool
	answered bool
	focused  bool = true
}
```

Confirm is a yes/no prompt driven by y/n or left/right keys.

[[Return to contents]](#Contents)

## focus
```v
fn (mut c Confirm) focus()
```

focus marks the confirm as accepting keys.

[[Return to contents]](#Contents)

## blur
```v
fn (mut c Confirm) blur()
```

blur marks the confirm as not accepting keys.

[[Return to contents]](#Contents)

## is_focused
```v
fn (c &Confirm) is_focused() bool
```

is_focused reports whether the confirm accepts keyboard input.

[[Return to contents]](#Contents)

## update
```v
fn (mut c Confirm) update(msg termkit.Msg)
```

update handles confirmation keys.

[[Return to contents]](#Contents)

## view
```v
fn (c Confirm) view() string
```

view renders the prompt and a highlighted choice.

[[Return to contents]](#Contents)

## Cursor
```v
struct Cursor {
pub mut:
	visible bool   = true
	glyph   string = '█'
}
```

Cursor is a blinking block driven by tick messages.

[[Return to contents]](#Contents)

## update
```v
fn (mut c Cursor) update(msg termkit.Msg)
```

update toggles visibility on each tick.

[[Return to contents]](#Contents)

## view
```v
fn (c Cursor) view() string
```

view renders the cursor or a blank cell.

[[Return to contents]](#Contents)

## FilePicker
```v
struct FilePicker {
pub mut:
	path        string
	entries     []string
	cursor      int
	height      int = 10
	width       int
	show_hidden bool
	selected    string
	// offset_x/offset_y locate the picker on screen for mouse hit-testing.
	offset_x int
	offset_y int
	focused  bool = true
	// show_size adds a humanized size column.
	show_size bool
	// show_permissions adds an rwxrwxrwx column.
	show_permissions bool
	// show_target marks symlinks with a trailing @.
	show_target bool
	// allowed_exts filters files by extension (directories always show).
	// An empty list shows everything.
	allowed_exts []string
	// auto_height sizes the picker to its entries.
	auto_height bool
mut:
	meta []EntryMeta
}
```

FilePicker browses directories and selects a file: arrows move, Enter descends or selects and Backspace ascends.

[[Return to contents]](#Contents)

## reload
```v
fn (mut p FilePicker) reload() !
```

reload refreshes the entry list from the current directory.

[[Return to contents]](#Contents)

## focus
```v
fn (mut p FilePicker) focus()
```

focus marks the picker as accepting keys.

[[Return to contents]](#Contents)

## blur
```v
fn (mut p FilePicker) blur()
```

blur marks the picker as not accepting keys.

[[Return to contents]](#Contents)

## is_focused
```v
fn (p &FilePicker) is_focused() bool
```

is_focused reports whether the picker accepts keyboard input.

[[Return to contents]](#Contents)

## selection
```v
fn (p FilePicker) selection() string
```

selection returns the last selected absolute path.

[[Return to contents]](#Contents)

## update
```v
fn (mut p FilePicker) update(msg termkit.Msg)
```

update handles navigation and selection keys.

[[Return to contents]](#Contents)

## view
```v
fn (p FilePicker) view() string
```

view renders a window of entries around the cursor.

[[Return to contents]](#Contents)

## FocusGroup
```v
struct FocusGroup {
pub mut:
	widgets []Focusable
	active  int
}
```

FocusGroup routes input to one focused widget at a time. Tab and shift+tab move focus; any other message is delivered only to the active widget.

[[Return to contents]](#Contents)

## add
```v
fn (mut g FocusGroup) add(widget Focusable)
```

add appends a widget and focuses it when it is the first one.

[[Return to contents]](#Contents)

## active_widget
```v
fn (mut g FocusGroup) active_widget() ?Focusable
```

active_widget returns the currently focused widget, if any.

[[Return to contents]](#Contents)

## focus_next
```v
fn (mut g FocusGroup) focus_next()
```

focus_next moves focus to the following widget.

[[Return to contents]](#Contents)

## focus_prev
```v
fn (mut g FocusGroup) focus_prev()
```

focus_prev moves focus to the previous widget.

[[Return to contents]](#Contents)

## focus_index
```v
fn (mut g FocusGroup) focus_index(index int)
```

focus_index focuses the widget at index.

[[Return to contents]](#Contents)

## update
```v
fn (mut g FocusGroup) update(msg termkit.Msg)
```

update routes a message to the focused widget.

[[Return to contents]](#Contents)

## view
```v
fn (mut g FocusGroup) view() string
```

view renders every widget in the group, one per line.

[[Return to contents]](#Contents)

## Help
```v
struct Help {
pub mut:
	bindings []Binding
	width    int
	// full renders two bindings per line instead of one per line.
	full bool
}
```

Help renders a compact keybinding list, or a two-column full view.

[[Return to contents]](#Contents)

## view
```v
fn (h Help) view() string
```

view renders the bindings.

[[Return to contents]](#Contents)

## List
```v
struct List {
pub mut:
	items    []string
	selected int
	filter   string
	height   int = 10
	width    int
	// offset_x/offset_y locate the list on screen for mouse hit-testing.
	offset_x int
	offset_y int
	// multi_select allows several items to be marked with the space key.
	multi_select bool
	marked       []bool
	focused      bool = true
	// status is a one-line footer shown when non-empty. Set it with
	// set_status and clear it with clear_status.
	status string
	// highlight_matches wraps the current filter match in reverse video.
	highlight_matches bool
	// cycle wraps the cursor from the last item to the first and back.
	cycle bool
	// filter_fn decides whether item matches query. The default is a
	// case-insensitive substring match. May be nil.
	filter_fn ?fn (item string, query string) bool
}
```

List is a filterable, scrollable selection list.

[[Return to contents]](#Contents)

## set_status
```v
fn (mut l List) set_status(s string)
```

set_status shows a footer line such as a spinner state or item count.

[[Return to contents]](#Contents)

## clear_status
```v
fn (mut l List) clear_status()
```

clear_status hides the footer line.

[[Return to contents]](#Contents)

## match_count
```v
fn (l List) match_count() int
```

match_count returns the number of items passing the current filter.

[[Return to contents]](#Contents)

## set_items
```v
fn (mut l List) set_items(items []string)
```

set_items replaces the items and resets selection and filter.

[[Return to contents]](#Contents)

## toggle
```v
fn (mut l List) toggle()
```

toggle marks or unmarks the selected item when multi_select is enabled.

[[Return to contents]](#Contents)

## selected_items
```v
fn (l List) selected_items() []string
```

selected_items returns the values of all marked items in declaration order.

[[Return to contents]](#Contents)

## is_focused
```v
fn (l &List) is_focused() bool
```

is_focused reports whether this list accepts keyboard input.

[[Return to contents]](#Contents)

## selected_item
```v
fn (l List) selected_item() string
```

selected_item returns the currently selected string, if any.

[[Return to contents]](#Contents)

## update
```v
fn (mut l List) update(msg termkit.Msg)
```

update handles navigation and filter editing.

[[Return to contents]](#Contents)

## view
```v
fn (l List) view() string
```

view renders the visible slice, marking the selection.

[[Return to contents]](#Contents)

## Paginator
```v
struct Paginator {
pub mut:
	page     int
	per_page int = 10
	total    int
	// style selects arabic (`‹ 1/3 ›`) or dot indicators.
	style PaginatorStyle = .arabic
	// arabic_format renders the page numbers; it receives page and pages.
	arabic_format string = '%d/%d'
	// active_dot and inactive_dot draw the dots indicator.
	active_dot   string = '●'
	inactive_dot string = '○'
}
```

Paginator tracks a page over an item count.

[[Return to contents]](#Contents)

## set_total
```v
fn (mut p Paginator) set_total(total int)
```

set_total updates the item count and keeps the page in range.

[[Return to contents]](#Contents)

## start
```v
fn (p Paginator) start() int
```

start returns the index of the first item on the current page.

[[Return to contents]](#Contents)

## end
```v
fn (p Paginator) end() int
```

end returns the index just past the last item on the current page.

[[Return to contents]](#Contents)

## update
```v
fn (mut p Paginator) update(msg termkit.Msg)
```

update handles left/right page navigation.

[[Return to contents]](#Contents)

## view
```v
fn (p Paginator) view() string
```

view renders a compact page indicator.

[[Return to contents]](#Contents)

## Progress
```v
struct Progress {
pub mut:
	percent int
	width   int = 20
	// gradient blends each bar cell from from to to. When off, the bar is
	// plain block characters.
	gradient bool
	from     style.Rgb
	to       style.Rgb
}
```

Progress is a percentage bar with optional color gradient.

[[Return to contents]](#Contents)

## set
```v
fn (mut p Progress) set(value int)
```

set clamps and stores a percentage.

[[Return to contents]](#Contents)

## view_at
```v
fn (p Progress) view_at(percent int) string
```

view_at renders the bar for percent without changing the stored value.

[[Return to contents]](#Contents)

## view
```v
fn (p Progress) view() string
```

view renders the bar and percentage.

[[Return to contents]](#Contents)

## Spinner
```v
struct Spinner {
pub mut:
	frames []string = ['⠋', '⠙', '⠹', '⠸', '⠼', '⠴', '⠦', '⠧', '⠇', '⠏']
	frame  int
	label  string
	// fps is informational: ticks arrive from the program's frame loop.
	fps int = 10
}
```

Spinner shows an animated progress indicator driven by TickMsg messages.

[[Return to contents]](#Contents)

## set_preset
```v
fn (mut s Spinner) set_preset(name string)
```

set_preset replaces the frames with a named animation.

[[Return to contents]](#Contents)

## update
```v
fn (mut s Spinner) update(msg termkit.Msg)
```

update advances the animation on any tick message.

[[Return to contents]](#Contents)

## view
```v
fn (s Spinner) view() string
```

view renders the current frame.

[[Return to contents]](#Contents)

## Stopwatch
```v
struct Stopwatch {
pub mut:
	running bool
	elapsed time.Duration
	last_at i64
	// id restricts updates to ticks with the same id. Zero accepts all.
	id int
}
```

Stopwatch accumulates elapsed time from TickMsg timestamps.

[[Return to contents]](#Contents)

## start
```v
fn (mut s Stopwatch) start()
```

start begins counting. The next tick establishes a fresh baseline so time spent paused is not counted.

[[Return to contents]](#Contents)

## stop
```v
fn (mut s Stopwatch) stop()
```

stop pauses counting.

[[Return to contents]](#Contents)

## reset
```v
fn (mut s Stopwatch) reset()
```

reset clears the elapsed time.

[[Return to contents]](#Contents)

## update
```v
fn (mut s Stopwatch) update(msg termkit.Msg)
```

update accumulates time between tick messages.

[[Return to contents]](#Contents)

## view
```v
fn (s Stopwatch) view() string
```

view renders seconds with one decimal place.

[[Return to contents]](#Contents)

## Table
```v
struct Table {
pub mut:
	headers  []string
	rows     [][]string
	widths   []int
	selected int
	// offset is the first visible row when height limits the view.
	offset int
	height int
	// header_style styles the header row. The zero style renders plainly.
	header_style style.Style
	// style_fn returns the style for a body cell. A zero style renders
	// the cell plainly. May be nil.
	style_fn ?fn (row int, col int) style.Style
}
```

Table renders rows of cells with a selectable row.

[[Return to contents]](#Contents)

## set_data
```v
fn (mut t Table) set_data(headers []string, rows [][]string)
```

set_data replaces the table contents.

[[Return to contents]](#Contents)

## update
```v
fn (mut t Table) update(msg termkit.Msg)
```

update moves the selection.

[[Return to contents]](#Contents)

## view
```v
fn (t Table) view() string
```

view renders the header and visible rows.

[[Return to contents]](#Contents)

## Tabs
```v
struct Tabs {
pub mut:
	tabs   []string
	active int
}
```

Tabs is a horizontal row of selectable tabs.

[[Return to contents]](#Contents)

## set_tabs
```v
fn (mut t Tabs) set_tabs(tabs []string)
```

set_tabs replaces the tab labels and selects the first one.

[[Return to contents]](#Contents)

## select
```v
fn (mut t Tabs) select(index int)
```

select activates the tab at index, if it exists.

[[Return to contents]](#Contents)

## active_name
```v
fn (t Tabs) active_name() string
```

active_name returns the label of the active tab, or an empty string.

[[Return to contents]](#Contents)

## update
```v
fn (mut t Tabs) update(msg termkit.Msg)
```

update handles left/right/home/end navigation for a key press.

[[Return to contents]](#Contents)

## view
```v
fn (t Tabs) view() string
```

view renders the tab row, marking the active tab with brackets.

[[Return to contents]](#Contents)

## TextArea
```v
struct TextArea {
pub mut:
	lines   []string
	row     int
	col     int
	width   int
	height  int
	focused bool = true
}
```

TextArea is a small multi-line editor.

[[Return to contents]](#Contents)

## focus
```v
fn (mut t TextArea) focus()
```

focus marks the text area as accepting keys.

[[Return to contents]](#Contents)

## blur
```v
fn (mut t TextArea) blur()
```

blur marks the text area as not accepting keys.

[[Return to contents]](#Contents)

## is_focused
```v
fn (t &TextArea) is_focused() bool
```

is_focused reports whether the text area accepts keyboard input.

[[Return to contents]](#Contents)

## set_text
```v
fn (mut t TextArea) set_text(text string)
```

set_text replaces the content and moves the cursor to the end.

[[Return to contents]](#Contents)

## text
```v
fn (t TextArea) text() string
```

text returns the joined content.

[[Return to contents]](#Contents)

## update
```v
fn (mut t TextArea) update(msg termkit.Msg)
```

update handles editing and navigation keys.

[[Return to contents]](#Contents)

## view
```v
fn (t TextArea) view() string
```

view renders a window of lines around the cursor.

[[Return to contents]](#Contents)

## TextInput
```v
struct TextInput {
pub mut:
	prompt   string = '> '
	value    string
	position int
	// mask, when non-zero, replaces each character in the rendered value.
	mask    u8
	focused bool = true
	// err holds the last validation error. It is shown after the value and
	// cleared by successful validation.
	err string
	// validate rejects or transforms the value after every edit. A nil
	// validator accepts everything.
	validate ?fn (string) !string
	// suggestions are offered completions for the current value.
	suggestions []string
}
```

TextInput is a single-line editable field.

[[Return to contents]](#Contents)

## validation_error
```v
fn (t TextInput) validation_error() string
```

validation_error returns the last validation error, if any.

[[Return to contents]](#Contents)

## is_valid
```v
fn (t TextInput) is_valid() bool
```

is_valid reports whether the current value passes validation.

[[Return to contents]](#Contents)

## suggest
```v
fn (t TextInput) suggest() []string
```

suggest returns the suggestions that start with the current value.

[[Return to contents]](#Contents)

## complete
```v
fn (mut t TextInput) complete() bool
```

complete replaces the value with the first matching suggestion and returns true.

[[Return to contents]](#Contents)

## focus
```v
fn (mut t TextInput) focus()
```

focus marks the input as accepting keys.

[[Return to contents]](#Contents)

## blur
```v
fn (mut t TextInput) blur()
```

blur marks the input as not accepting keys.

[[Return to contents]](#Contents)

## is_focused
```v
fn (t &TextInput) is_focused() bool
```

is_focused reports whether this input accepts keyboard input.

[[Return to contents]](#Contents)

## update
```v
fn (mut t TextInput) update(msg termkit.Msg)
```

update handles editing keys and printable text.

[[Return to contents]](#Contents)

## view
```v
fn (t TextInput) view() string
```

view renders the prompt, value and a cursor marker. When mask is set, the value is hidden behind the mask glyph. A validation error is appended when set.

[[Return to contents]](#Contents)

## Timer
```v
struct Timer {
pub mut:
	remaining time.Duration
	last_at   i64
	running   bool
	// id restricts updates to ticks with the same id. Zero accepts all.
	id int
}
```

Timer counts down from a duration and reports completion through done().

[[Return to contents]](#Contents)

## start
```v
fn (mut t Timer) start()
```

start begins counting down. The next tick establishes a fresh baseline so time spent paused is not counted.

[[Return to contents]](#Contents)

## stop
```v
fn (mut t Timer) stop()
```

stop pauses the countdown.

[[Return to contents]](#Contents)

## done
```v
fn (t Timer) done() bool
```

done reports whether the countdown reached zero.

[[Return to contents]](#Contents)

## update
```v
fn (mut t Timer) update(msg termkit.Msg)
```

update decrements the remaining time from tick timestamps.

[[Return to contents]](#Contents)

## view
```v
fn (t Timer) view() string
```

view renders the remaining whole seconds.

[[Return to contents]](#Contents)

## Tree
```v
struct Tree {
pub mut:
	nodes  []TreeNode
	cursor int
	// open_marker prefixes expanded nodes with children.
	open_marker string = '▾ '
	// closed_marker prefixes collapsed nodes with children.
	closed_marker string = '▸ '
	// leaf_marker prefixes childless nodes.
	leaf_marker string = '  '
	// cursor_marker prefixes the selected node.
	cursor_marker string = '> '
	// indent is repeated per depth level.
	indent string = '  '
	// height limits the visible window; 0 shows everything.
	height int
}
```

Tree is a navigable, collapsible hierarchy of nodes.

[[Return to contents]](#Contents)

## set_nodes
```v
fn (mut t Tree) set_nodes(nodes []TreeNode)
```

set_nodes replaces the tree contents and selects the first node.

[[Return to contents]](#Contents)

## add_node
```v
fn (mut t Tree) add_node(label string, parent int) int
```

add_node appends a node and returns its index.

[[Return to contents]](#Contents)

## selected_label
```v
fn (t Tree) selected_label() string
```

selected_label returns the label of the selected node, or an empty string.

[[Return to contents]](#Contents)

## update
```v
fn (mut t Tree) update(msg termkit.Msg)
```

update handles tree navigation and expansion for a key press.

[[Return to contents]](#Contents)

## view
```v
fn (t Tree) view() string
```

view renders the visible nodes with indentation and expand markers.

[[Return to contents]](#Contents)

## TreeNode
```v
struct TreeNode {
pub mut:
	label    string
	parent   int  = -1
	expanded bool = true
}
```

TreeNode is a node in a Tree. Children are nodes whose parent equals this node's index in the tree's node array.

[[Return to contents]](#Contents)

## Viewport
```v
struct Viewport {
pub mut:
	lines  []string
	offset int
	height int = 10
	width  int
	// offset_x/offset_y locate the viewport on screen for mouse hit-testing.
	offset_x int
	offset_y int
	// gutter shows line numbers when true.
	gutter bool
mut:
	last_find string
	find_pos  int = -1
}
```

Viewport shows a scrollable window over a list of lines.

[[Return to contents]](#Contents)

## set_content
```v
fn (mut v Viewport) set_content(lines []string)
```

set_content replaces the content and keeps the offset in range.

[[Return to contents]](#Contents)

## line_count
```v
fn (v Viewport) line_count() int
```

line_count returns the total number of content lines.

[[Return to contents]](#Contents)

## scroll_percent
```v
fn (v Viewport) scroll_percent() int
```

scroll_percent returns how far the viewport has scrolled from 0 to 100.

[[Return to contents]](#Contents)

## find
```v
fn (mut v Viewport) find(query string) bool
```

find jumps to the first line containing query and returns true.

[[Return to contents]](#Contents)

## find_next
```v
fn (mut v Viewport) find_next() bool
```

find_next jumps to the next line containing the last find query, wrapping around. It returns false when nothing matches.

[[Return to contents]](#Contents)

## update
```v
fn (mut v Viewport) update(msg termkit.Msg)
```

update handles scrolling keys.

[[Return to contents]](#Contents)

## view
```v
fn (v Viewport) view() string
```

view renders the visible lines.

[[Return to contents]](#Contents)

#### Powered by vdoc.
