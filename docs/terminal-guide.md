# Terminal queries, canvas and pretty printing

This guide covers the M13 layer: terminal capability replies, adaptive colors,
OS-level state, layered canvases and static tree/list rendering. These APIs are
pure where possible, so models can be tested by injecting messages without a
real terminal.

## Querying the terminal

`query_terminal` writes a query sequence. Replies are decoded only while that
query is outstanding, so unrelated keys are never mistaken for reports.
term.ui stops escape sequences at the first letter on Unix, so OSC replies
arrive as several key events; the runtime reassembles them before decoding.
Unrelated key input ends the query window; resize and mouse events are passed
through without cancelling it:

| Query | Reply message |
| --- | --- |
| `.device_attrs` | `DeviceAttrsMsg` with `ids []int` |
| `.bg_color` | `BackgroundColorMsg` with `color TerminalColor` |
| `.fg_color` | `ForegroundColorMsg` with `color TerminalColor` |
| `.cursor_pos` | `CursorPositionMsg` with zero-based `x`, `y` |
| `.clipboard_read` | `ClipboardMsg` with `text` |

```v ignore
fn (mut m Model) init() termkit.Cmd {
	return termkit.batch(termkit.query_terminal(.bg_color), termkit.query_terminal(.cursor_pos))
}

fn (mut m Model) update(msg termkit.Msg) (termkit.Model, termkit.Cmd) {
	match msg {
		termkit.BackgroundColorMsg {
			m.dark = msg.color.is_dark()
		}
		termkit.CursorPositionMsg {
			m.cursor = msg
		}
		else {}
	}
	return m, termkit.no_cmd
}
```

`TerminalColor.rgb()` converts the 16-bit channels to `style.Rgb` for styling;
`is_dark()` uses perceived luminance. `terminal_query(kind)` returns the raw
escape sequence, and `decode_terminal_report(raw)` converts a complete reply
into a message when you need to parse input yourself. Both OSC terminators (ST
and BEL) are accepted; an unterminated payload is never decoded. Terminals
that do not answer leave the model on its previous value and the pending query
expires after two seconds.

Because `CSI row;colR` and modified F3/F4 reports share the same shape, a
cursor query can capture an F3/F4 press made during that two-second window.
Avoid issuing cursor queries at the moment the user is likely to press those
keys.

## Adaptive colors

`style.ColorScheme` holds a light and a dark variant:

```v ignore
scheme := style.ColorScheme{
	light: style.rgb(20, 20, 20)
	dark:  style.rgb(230, 230, 230)
}
foreground := scheme.resolve(dark_background)  // explicit
foreground = scheme.resolve_auto()             // COLORFGBG, else dark
```

Color math is available in `termkit.style`: `blend_rgb`, `darken`, `lighten`,
`alpha_blend`, `complementary`, plus `Rgb.luminance()` and `Rgb.is_dark()`.
`detect_dark_background()` reads `COLORFGBG` and returns `?bool` when the
variable is absent or unparseable.

To force a deterministic profile in tests or screenshots, return
`set_color_profile(.ansi256)` from `update`. The runtime keeps the override for
later frames and repaints with the new palette. Extra attributes are
`attr_faint`, `attr_blink`, `attr_strike`, `UnderlineStyle`, `underline_color`
and `link` (OSC 8); `tab_width` expands tabs during `Style.render`.

## Clipboard, cursor and OS progress

```v ignore
// OSC 52 clipboard write and read.
return termkit.batch(termkit.copy_to_clipboard('text'), termkit.query_terminal(.clipboard_read))

// Native cursor: position, DECSCUSR shape and OSC 12 color.
return termkit.set_cursor(termkit.Cursor{
	x: 4, y: 9, shape: .bar, color: '#ffffff', blink: true
})

// Typed OS taskbar/dock progress.
return termkit.set_task_status(termkit.TaskStatus{ state: .normal, value: 60 })
```

`cursor_sequences(c)` and `task_progress_seq(state, value)` return the raw
sequences when you need to write them yourself. `read_env(keys)` captures
environment variables into an `EnvMsg`, which is useful for testable models
that cannot call `os.getenv` directly.

## Layered canvas

`termkit.layout.Compositor` stacks `Layer` values and hit-tests coordinates.
Higher `z` wins; spaces are transparent, so a layer never erases cells below
it. A hidden border reserves the same layout as a visible one.

```v ignore
mut canvas := layout.Compositor{ width: 20, height: 5 }
canvas.add_layer(layout.Layer{ id: 'bg', content: '#####', x: 0, y: 0, z: 0 })
canvas.add_layer(layout.Layer{ id: 'label', content: 'OK', x: 1, y: 1, z: 1 })
block := canvas.render()
topmost := canvas.hit(1, 1) // 'label'
```

## Static lists and trees

`termkit.pretty` renders plain strings for logs, docs and headless output:

```v ignore
items := pretty.list(['one', 'two'], pretty.ListOptions{ numbered: true })
// 1. one
// 2. two

root := pretty.node('root', pretty.node('child', pretty.node('leaf')))
tree := pretty.tree(root, pretty.TreeOptions{})
// root
// └── child
//     └── leaf
```

`TreeOptions{ ascii: true }` switches to ASCII connectors (`|--` for a child
and a backtick followed by two dashes for the last child).

## Border catalog

`BorderKind` selects `none`, `single`, `rounded`, `double`, `thick`, `block`,
`ascii` or `hidden`. Colors can be set for the whole border with `border_fg`,
per side with `BorderSides`, or blended with `BorderGradient`:

```v ignore
s := style.Style{
	border: .rounded
	border_sides: style.BorderSides{ top: '31', left: '34' }
}
gradient := style.Style{
	border: .single
	width: 30
	border_gradient: style.BorderGradient{
		from: style.rgb(255, 0, 0)
		to: style.rgb(0, 0, 255)
		vertical: false
	}
}
```
