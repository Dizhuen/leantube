package main

import clay "../vendor/clay"

// Official YouTube Android TV (Cobalt) dark palette.
COLOR_BACKGROUND :: clay.Color{15, 15, 15, 255}
COLOR_RAIL_BG :: clay.Color{20, 20, 20, 248}
COLOR_SURFACE :: clay.Color{33, 33, 33, 255}
COLOR_HOVER :: clay.Color{56, 56, 56, 255}
COLOR_PANEL :: clay.Color{24, 24, 24, 232}
COLOR_BADGE :: clay.Color{0, 0, 0, 212}
COLOR_TRACK :: clay.Color{88, 88, 88, 255}
COLOR_BUFFERED :: clay.Color{168, 168, 168, 255}
COLOR_SPONSOR :: clay.Color{34, 197, 94, 255}
COLOR_TEXT :: clay.Color{241, 241, 241, 255}
COLOR_MUTED :: clay.Color{170, 170, 170, 255}
COLOR_GLASS :: clay.Color{255, 255, 255, 42}
COLOR_GLASS_HOVER :: clay.Color{255, 255, 255, 76}
// Rectangle userData can borrow this color for the shared popup shadow.
POPUP_SHADOW := clay.Color{0, 0, 0, 128}
// YouTube Red accent for playback progress, watched bars, and brand badge.
COLOR_ACCENT :: clay.Color{255, 0, 0, 255}

// Darken the page behind a centered popup. Popups use zIndex 11.
modal_scrim :: proc() {
	if clay.UI()(
	{
		layout = {
			sizing = {
				width = clay.SizingFixed(view_width),
				height = clay.SizingFixed(view_height),
			},
		},
		backgroundColor = {0, 0, 0, 176},
		floating = {attachTo = .Root, zIndex = 10},
	},
	) {}
}
