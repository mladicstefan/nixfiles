hl.config({
	ecosystem = {
		enforce_permissions = 1,
		no_update_news = true,
		no_donation_nag = true,
	},
	general = {
		gaps_in = 4,
		gaps_out = 8,
		border_size = 1,
		col = {
			active_border = "rgba(ffffff30)",
			inactive_border = "rgba(ffffff12)",
		},
		resize_on_border = true,
		allow_tearing = false,
		layout = "dwindle",
	},
	decoration = {
		rounding = 12,
		rounding_power = 2,
		active_opacity = 1,
		inactive_opacity = 1,
		shadow = {
			enabled = true,
			range = 40,
			render_power = 4,
			offset = "0 8",
			color = "rgba(0000006e)",
		},
		blur = {
			enabled = true,
			size = 20,
			passes = 3,
			new_optimizations = true,
			ignore_opacity = true,
			vibrancy = 0.2,
		},
	},
	animations = {
		enabled = true,
	},
	dwindle = {
		preserve_split = true,
	},
	master = {
		new_status = "master",
	},
	misc = {
		force_default_wallpaper = 0,
		disable_hyprland_logo = true,
	},
	input = {
		kb_layout = "us,rs",
		kb_variant = ",latin",
		kb_model = "",
		kb_options = "grp:alt_shift_toggle",
		kb_rules = "",
		follow_mouse = 1,
		sensitivity = 0.8,
		touchpad = {
			natural_scroll = true,
			tap_to_click = true,
		},
	},
})
