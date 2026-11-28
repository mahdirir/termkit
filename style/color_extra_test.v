module style

import os

fn test_rgb_luminance_and_is_dark() {
	black := rgb(0, 0, 0)
	white := rgb(255, 255, 255)
	assert black.is_dark()
	assert !white.is_dark()
	assert black.luminance() == 0.0
	assert white.luminance() == 255.0
	// Green weighs more than red or blue in perceived brightness.
	assert rgb(0, 200, 0).luminance() > rgb(200, 0, 0).luminance()
}

fn test_alpha_blend() {
	black := rgb(0, 0, 0)
	white := rgb(255, 255, 255)
	half := alpha_blend(black, white, 0.5)
	assert half.r == 127
	assert half.g == 127
	assert half.b == 127
	// Alpha 0 leaves the background untouched; alpha 1 selects the foreground.
	assert alpha_blend(black, white, 0.0).r == 255
	assert alpha_blend(black, white, 1.0).r == 0
	assert alpha_blend(black, white, -1.0).r == 255
	assert alpha_blend(black, white, 2.0).r == 0
}

fn test_color_scheme_resolve() {
	scheme := ColorScheme{ light: rgb(10, 20, 30), dark: rgb(40, 50, 60) }
	assert scheme.resolve(true).r == 40
	assert scheme.resolve(false).r == 10
}

fn test_color_scheme_resolve_auto() {
	previous := os.getenv('COLORFGBG')
	defer {
		if previous == '' {
			os.unsetenv('COLORFGBG')
		} else {
			os.setenv('COLORFGBG', previous, true)
		}
	}
	scheme := ColorScheme{ light: rgb(10, 20, 30), dark: rgb(40, 50, 60) }
	os.setenv('COLORFGBG', '15;0', true)
	assert scheme.resolve_auto().r == 40
	os.setenv('COLORFGBG', '0;7', true)
	assert scheme.resolve_auto().r == 10
	os.unsetenv('COLORFGBG')
	assert scheme.resolve_auto().r == 40
}

fn test_detect_dark_background() {
	previous := os.getenv('COLORFGBG')
	defer {
		if previous == '' {
			os.unsetenv('COLORFGBG')
		} else {
			os.setenv('COLORFGBG', previous, true)
		}
	}
	os.setenv('COLORFGBG', '7;8', true)
	assert detect_dark_background() or { false }
	os.setenv('COLORFGBG', '0;7', true)
	assert !(detect_dark_background() or { true })
	os.setenv('COLORFGBG', '15;253', true)
	assert !(detect_dark_background() or { true })
	os.unsetenv('COLORFGBG')
	match detect_dark_background() {
		none {}
		else {
			assert false
		}
	}
}
