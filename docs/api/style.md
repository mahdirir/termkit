# module style


## Contents
- [Constants](#Constants)
- [alpha_blend](#alpha_blend)
- [ansi256_bg](#ansi256_bg)
- [ansi256_fg](#ansi256_fg)
- [blend_rgb](#blend_rgb)
- [complementary](#complementary)
- [darken](#darken)
- [detect_dark_background](#detect_dark_background)
- [expand_tabs](#expand_tabs)
- [from_hex](#from_hex)
- [lighten](#lighten)
- [rgb](#rgb)
- [wrap_text](#wrap_text)
- [BorderKind.from](#BorderKind.from)
- [BorderSide.from](#BorderSide.from)
- [UnderlineStyle.from](#UnderlineStyle.from)
- [BorderKind](#BorderKind)
- [BorderSide](#BorderSide)
- [UnderlineStyle](#UnderlineStyle)
- [BorderGradient](#BorderGradient)
- [BorderSides](#BorderSides)
- [ColorScheme](#ColorScheme)
  - [resolve](#resolve)
  - [resolve_auto](#resolve_auto)
- [Rgb](#Rgb)
  - [fg](#fg)
  - [bg](#bg)
  - [luminance](#luminance)
  - [is_dark](#is_dark)
- [Style](#Style)
  - [sgr](#sgr)
  - [apply](#apply)
  - [inherit](#inherit)
  - [render](#render)

## Constants
```v
const attr_bold = u8(1)
```

attr_bold marks text as bold.

[[Return to contents]](#Contents)

```v
const attr_italic = u8(2)
```

attr_italic marks text as italic.

[[Return to contents]](#Contents)

```v
const attr_underline = u8(4)
```

attr_underline marks text as underlined.

[[Return to contents]](#Contents)

```v
const attr_reverse = u8(8)
```

attr_reverse marks text as reverse video.

[[Return to contents]](#Contents)

```v
const attr_faint = u8(16)
```

attr_faint marks text as faint.

[[Return to contents]](#Contents)

```v
const attr_blink = u8(32)
```

attr_blink marks text as blinking.

[[Return to contents]](#Contents)

```v
const attr_strike = u8(64)
```

attr_strike marks text as struck through.

[[Return to contents]](#Contents)

## alpha_blend
```v
fn alpha_blend(fg Rgb, bg Rgb, alpha f64) Rgb
```

alpha_blend composites fg over bg, treating alpha in [0, 1] as the opacity of fg. Values outside the range are clamped by blend_rgb.

[[Return to contents]](#Contents)

## ansi256_bg
```v
fn ansi256_bg(index u8) string
```

ansi256_bg returns the SGR parameter for an indexed background color.

[[Return to contents]](#Contents)

## ansi256_fg
```v
fn ansi256_fg(index u8) string
```

ansi256_fg returns the SGR parameter for an indexed foreground color.

[[Return to contents]](#Contents)

## blend_rgb
```v
fn blend_rgb(a Rgb, b Rgb, t f64) Rgb
```

blend_rgb linearly interpolates between a and b by t in [0, 1].

[[Return to contents]](#Contents)

## complementary
```v
fn complementary(c Rgb) Rgb
```

complementary returns the channel-inverted color.

[[Return to contents]](#Contents)

## darken
```v
fn darken(c Rgb, t f64) Rgb
```

darken moves a color toward black by t in [0, 1].

[[Return to contents]](#Contents)

## detect_dark_background
```v
fn detect_dark_background() ?bool
```

detect_dark_background reads COLORFGBG to guess a dark background. It returns none when the variable is absent or unparseable. Many terminals set COLORFGBG as "fg;bg" with 0-6 and 8 meaning dark backgrounds.

[[Return to contents]](#Contents)

## expand_tabs
```v
fn expand_tabs(text string, tab_width int) string
```

expand_tabs replaces tab characters with tab_width spaces.

[[Return to contents]](#Contents)

## from_hex
```v
fn from_hex(text string) ?Rgb
```

from_hex parses a #RRGGBB string into a color.

[[Return to contents]](#Contents)

## lighten
```v
fn lighten(c Rgb, t f64) Rgb
```

lighten moves a color toward white by t in [0, 1].

[[Return to contents]](#Contents)

## rgb
```v
fn rgb(r u8, g u8, b u8) Rgb
```

rgb creates a color from three 8-bit channels.

[[Return to contents]](#Contents)

## wrap_text
```v
fn wrap_text(text string, width int) string
```

wrap_text wraps text to at most width visible cells per line, breaking on spaces. ANSI escape sequences ride along with their word and never count toward the width.

[[Return to contents]](#Contents)

## BorderKind.from
```v
fn BorderKind.from[W](input W) !BorderKind
```

from returns the `BorderKind` value of an integer or of a field name, or an error if there is none.

[[Return to contents]](#Contents)

## BorderSide.from
```v
fn BorderSide.from[W](input W) !BorderSide
```

from returns the `BorderSide` value of an integer or of a field name, or an error if there is none.

[[Return to contents]](#Contents)

## UnderlineStyle.from
```v
fn UnderlineStyle.from[W](input W) !UnderlineStyle
```

from returns the `UnderlineStyle` value of an integer or of a field name, or an error if there is none.

[[Return to contents]](#Contents)

## BorderKind
```v
enum BorderKind {
	none
	single
	rounded
	double
	thick
	block
	ascii
	hidden
}
```

BorderKind selects the characters used for a box border.

[[Return to contents]](#Contents)

## BorderSide
```v
enum BorderSide {
	top
	right
	bottom
	left
}
```

BorderSide identifies one side of a box border.

[[Return to contents]](#Contents)

## UnderlineStyle
```v
enum UnderlineStyle {
	none
	single
	double
	curly
	dotted
	dashed
}
```

UnderlineStyle selects the underline variant (SGR 4:x).

[[Return to contents]](#Contents)

## BorderGradient
```v
struct BorderGradient {
pub:
	from     Rgb
	to       Rgb
	vertical bool = true
}
```

BorderGradient blends between two colors along a border. A vertical gradient runs from top to bottom; otherwise it runs from left to right.

[[Return to contents]](#Contents)

## BorderSides
```v
struct BorderSides {
pub:
	top    string
	right  string
	bottom string
	left   string
}
```

BorderSides holds SGR parameter strings for each border side. Empty fields fall back to Style.border_fg.

[[Return to contents]](#Contents)

## ColorScheme
```v
struct ColorScheme {
pub:
	light Rgb
	dark  Rgb
}
```

ColorScheme holds one color with light and dark terminal variants.

[[Return to contents]](#Contents)

## resolve
```v
fn (s ColorScheme) resolve(dark_bg bool) Rgb
```

resolve picks the variant for a dark or light background.

[[Return to contents]](#Contents)

## resolve_auto
```v
fn (s ColorScheme) resolve_auto() Rgb
```

resolve_auto picks a variant using COLORFGBG when it is available. Unknown environments default to the dark variant, which matches most terminals.

[[Return to contents]](#Contents)

## Rgb
```v
struct Rgb {
pub:
	r u8
	g u8
	b u8
}
```

Rgb is an 8-bit-per-channel color.

[[Return to contents]](#Contents)

## fg
```v
fn (c Rgb) fg() string
```

fg returns the SGR parameter string for a 24-bit foreground color.

[[Return to contents]](#Contents)

## bg
```v
fn (c Rgb) bg() string
```

bg returns the SGR parameter string for a 24-bit background color.

[[Return to contents]](#Contents)

## luminance
```v
fn (c Rgb) luminance() f64
```

luminance returns perceived brightness on a 0..255 scale.

[[Return to contents]](#Contents)

## is_dark
```v
fn (c Rgb) is_dark() bool
```

is_dark reports whether the color is closer to black than white.

[[Return to contents]](#Contents)

## Style
```v
struct Style {
pub mut:
	fg      string
	bg      string
	attrs   u8
	border  BorderKind = .none
	padding int
	margin  int
	align   layout.Align = .start
	width   int
	title   string
	// max_width clamps the rendered block to at most this many visible cells.
	// Values <= 0 mean no clamp.
	max_width int
	// max_height truncates the rendered block to at most this many lines.
	// Values <= 0 mean no clamp.
	max_height int
	// inline disables border, padding, margin and width so the style only
	// contributes inline SGR attributes.
	inline bool
	// underline_style selects the underline variant. .none keeps attr_underline.
	underline_style UnderlineStyle = .none
	// underline_color is the SGR parameter for the underline color.
	underline_color string
	// link wraps rendered output in an OSC8 hyperlink when non-empty. The
	// diffing renderer only parses SGR, so linked output is best used with
	// Style.apply rather than the cell renderer.
	link string
	// tab_width expands tab characters to this many spaces during render.
	// Values <= 0 leave tabs untouched.
	tab_width int
	// border_fg is the SGR parameter for the border color. Empty keeps the
	// style foreground.
	border_fg string
	// border_sides overrides border_fg per side. Empty fields keep border_fg.
	border_sides ?BorderSides
	// border_gradient overrides both border_fg and border_sides with a blended
	// truecolor border.
	border_gradient ?BorderGradient
}
```

Style describes how a block of text is rendered.

[[Return to contents]](#Contents)

## sgr
```v
fn (s Style) sgr() string
```

sgr returns the SGR sequence that activates this style.

[[Return to contents]](#Contents)

## apply
```v
fn (s Style) apply(text string) string
```

apply wraps text in this style and a trailing reset. When link is set, the result is additionally wrapped in an OSC8 hyperlink.

[[Return to contents]](#Contents)

## inherit
```v
fn (s Style) inherit(other Style) Style
```

inherit returns a copy of s with every unset field taken from other. Empty strings, zero numbers, .none variants and .start alignment count as unset; attribute bits are combined.

[[Return to contents]](#Contents)

## render
```v
fn (s Style) render(text string) string
```

render lays out text with margin, padding, alignment and an optional border. The returned string contains SGR codes the termkit renderer parses. Inline styles skip block layout; max_width and max_height clamp the block.

[[Return to contents]](#Contents)

#### Powered by vdoc.
