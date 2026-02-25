-- Surround text objects with characters
return {
	'nvim-mini/mini.surround',
	version = '*',
	opts = {
		mappings = {
			add = '<leader>sa',
			delete = '<leader>sd',
			find = '<leader>sf',
			find_left = '<leader>sF',
			highlight = '<leader>sh',
			replace = '<leader>sr',
		},
		respect_selection_type = true,
	},
}
