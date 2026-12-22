local wm = "Window Management"
local d = "[" .. wm .. "]"

hl.monitor({
	output = "eDP-1",
	mode = "1920x1200@60",
	position = "0x0",
	scale = "1",
})

hl.monitor({
	output = "DP-5",
	mode = "1920x1080@60",
	position = "1920x0",
	scale = "1",
})

hl.monitor({
	output = "HDMI-A-1",
	mode = "1920x1080@60",
	position = "1920x0",
	scale = "1",
})

hl.monitor({
	output = "DP-6",
	mode = "1920x1080@60",
	position = "3840x0",
	scale = "1",
})

hl.device({
	name = "wacom-one-by-wacom-m-pen",
	output = "eDP-1",
})
