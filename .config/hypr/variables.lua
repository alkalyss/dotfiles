local colors = require("mocha")

hl.config({
	xwayland = {
		force_zero_scaling = true,
	},

	render = {
		cm_auto_hdr = 1,
		cm_sdr_eotf = 1,
		-- direct_scanout = 0,
	},

	cursor = {
		inactive_timeout = 5,
	},

	general = {
		gaps_in = 0,
		gaps_out = 0,

		border_size = 1,

		col = {
			active_border = {colors = {colors.red, colors.maroon}, angle = 45},
			inactive_border = colors.base,
		},

		-- Set to true enable resizing windows by clicking and dragging on borders and gaps
		resize_on_border = false,

		-- Please see https://wiki.hyprland.org/Configuring/Tearing/ before you turn this on
		allow_tearing = false,

		layout = "dwindle",
	},

	decoration = {
		rounding = 10,
		rounding_power = 2,

		active_opacity = 1.0,
		inactive_opacity = 1.0,

		shadow = {
			enabled = true,
			range = 7,
			render_power = 3,
			color = colors.base,
		},

		blur = {
			enabled = true,
			size = 10,
			passes = 2,
		}
	},

	animations = {
		enabled = true,
	},

	-- Dwindle layout settings
	dwindle = {
		force_split = 2, -- Split to the right and down
		preserve_split = true, -- You probably want this
	},

	-- Master layout settings
	master = {
		new_status = "slave",
	},

	misc = {
		force_default_wallpaper = 0, -- Set to 0 or 1 to disable the anime mascot wallpapers
		disable_hyprland_logo = true, -- If true disables the random hyprland logo / anime girl background. :(
		disable_splash_rendering = true,
	},
	-- https://wiki.hyprland.org/Configuring/Variables/#misc

	-- Disable the news and donation nag

	ecosystem = {
		no_update_news = true,
		no_donation_nag = true,
	},

})
