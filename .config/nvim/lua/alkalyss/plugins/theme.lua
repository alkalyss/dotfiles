-- Color theme
return {
	"catppuccin/nvim",
	name = "catppuccin",
	priority = 1000,
	init = function ()
		vim.cmd.colorscheme("catppuccin-nvim")
	end,
	opts = {
		flavour = "mocha",
		transparent_background = true,
		float = {
			transparent = true
		}
	}
}
