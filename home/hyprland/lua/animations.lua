hl.curve("snappy", { type = "bezier", points = { { 0.2, 1.0 }, { 0.3, 1.0 } } })
hl.curve("snap", { type = "bezier", points = { { 0.33, 1 }, { 0.68, 1 } } })
hl.curve("smoothOut", { type = "bezier", points = { { 0.36, 0 }, { 0.66, -0.56 } } })
hl.curve("smoothIn", { type = "bezier", points = { { 0.25, 1 }, { 0.5, 1 } } })
hl.curve("overshot", { type = "bezier", points = { { 0.05, 0.9 }, { 0.1, 1.05 } } })
hl.animation({
	leaf = "windows",
	enabled = true,
	speed = 3,
	bezier = "snappy",
	style = "popin 80%",
})
hl.animation({
	leaf = "windowsIn",
	enabled = true,
	speed = 2,
	bezier = "snappy",
	style = "popin 80%",
})
hl.animation({
	leaf = "windowsOut",
	enabled = true,
	speed = 2,
	bezier = "smoothOut",
	style = "popin 80%",
})
hl.animation({
	leaf = "windowsMove",
	enabled = true,
	speed = 2,
	bezier = "snap",
})
hl.animation({
	leaf = "border",
	enabled = true,
	speed = 4,
	bezier = "snap",
})
hl.animation({
	leaf = "fade",
	enabled = true,
	speed = 2,
	bezier = "smoothIn",
})
hl.animation({
	leaf = "fadeIn",
	enabled = true,
	speed = 2,
	bezier = "smoothIn",
})
hl.animation({
	leaf = "fadeOut",
	enabled = true,
	speed = 2,
	bezier = "smoothOut",
})
hl.animation({
	leaf = "workspaces",
	enabled = true,
	speed = 2,
	bezier = "snap",
	style = "fade",
})
hl.animation({
	leaf = "layers",
	enabled = true,
	speed = 2,
	bezier = "snap",
	style = "fade",
})
