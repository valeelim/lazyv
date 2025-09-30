-- Taken from: https://github.com/NvChad/NvChad/blob/v2.5/lua/nvchad/configs/nvimtree.lua
require("nvim-tree").setup({
	filters = {},
	disable_netrw = true,
	hijack_cursor = true,
	sync_root_with_cwd = true,
	update_focused_file = {
		enable = true,
		update_root = false,
	},
	view = {
		width = 30,
		preserve_window_proportions = true,
	},
	renderer = {
		root_folder_label = false,
		highlight_git = true,
		indent_markers = { enable = true },
		icons = {
			glyphs = {
				default = "󰈚",
				folder = {
					default = "",
					empty = "",
					empty_open = "",
					open = "",
					symlink = "",
				},
				git = { unmerged = "" },
			},
		},
	},
	git = {
		enable = true,
		ignore = false,
	},
})

-- global
vim.api.nvim_set_keymap("n", "<C-h>", ":NvimTreeToggle<cr>", { silent = true, noremap = true })

local api = require("nvim-tree.api")

-- on_attach
vim.keymap.set("n", "L", api.tree.focus)
vim.keymap.set("n", "H", api.tree.collapse_all)
