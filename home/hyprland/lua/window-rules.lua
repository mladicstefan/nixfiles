hl.window_rule({
	match = { class = ".*" },
	suppress_event = "maximize",
})

hl.window_rule({
	match = {
		class = "^$",
		title = "^$",
		xwayland = true,
		float = true,
		fullscreen = false,
		pin = false,
	},
	no_focus = true,
})

hl.window_rule({
	match = { class = ".*" },
	opacity = "0.90 0.90",
})

hl.window_rule({
	match = { class = "^(zen|firefox|chromium|Chromium|google-chrome)$" },
	opacity = "1.0 1.0",
})

hl.window_rule({
	match = { class = "^(mpv|com.obsproject.Studio|obs)$" },
	opacity = "1.0 1.0",
})

hl.window_rule({
	match = { class = "^(org.pwmt.zathura|sioyek|calibre-gui|calibre)$" },
	opacity = "1.0 1.0",
})

hl.window_rule({
	match = { title = "^(.*[Ss]creen[Ss]hare.*)$" },
	opacity = "1.0 1.0",
})
