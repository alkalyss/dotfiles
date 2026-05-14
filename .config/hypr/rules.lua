hl.window_rule({
	name = "suppress-maximize-events",
	match = {
		class = ".*",
	},
	suppress_event = "maximize",
})

hl.window_rule({
	name = "fix-xwayland-drags",
	match = {
		class = "^$",
		title = "^$",
		xwayland = true,
		float = true,
		fullscreen = false,
		pin = false
	},
	no_focus = true,
})

hl.window_rule({
	name = "xwaylandvideobridge-fix",
	match = {
		class = "xwaylandvideobridge",
	},
	no_initial_focus = true,
	no_focus = true,
	no_anim = true,
	no_blur = true,
	max_size = {1, 1},
	opacity = 0.0,
})

hl.window_rule({
	name = "discord-on-workspace-5",
	match = {
		class = "discord",
	},
	workspace = 5,
})

hl.window_rule({
	name = "browser-on-workspace-1",
	match = {
		class = BROWSER .. ".*",
	},
	workspace = 1
})
