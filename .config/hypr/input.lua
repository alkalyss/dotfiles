hl.config({
	input = {
		kb_layout = "us, gr",
		kb_variant = "",
		kb_model = "pc104",

		-- Toggle keyboard layouts: Win+Space
		-- Terminate graphical session: Ctrl+Alt+Backspace
		-- Capslock: LShift+RShift, Shift cancels
		kb_options = "grp:win_space_toggle, terminate:ctrl_alt_bksp, shift:both_capslock_cancel",

		repeat_delay = 250,
		repeat_rate = 50,

		numlock_by_default = true,

		follow_mouse = 1,

		sensitivity = 0, -- -1.0 - 1.0, 0 means no modification.
		accel_profile = "adaptive",

		touchpad = {
			natural_scroll = true,
			tap_button_map = "lrm",
			clickfinger_behavior = true,
			tap_to_click = true,
		}
	},
})

hl.device({
	name = "elan06fa:00-04f3:3293-touchpad",
	sensitivity = 0.1,
	accel_profile = "adaptive"
})

hl.device({
	name = "logitech-gaming-mouse-g502",
	accel_profile = "flat"
})
