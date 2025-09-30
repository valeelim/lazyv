local mocha = require("catppuccin.palettes").get_palette("mocha")

require("bufferline").setup({
	highlights = require("catppuccin.groups.integrations.bufferline").get({
		custom = {
			all = {
				fill = { bg = "#000000" },
			},
			mocha = {
				background = { fg = mocha.text },
			},
			latte = {
				background = { fg = "#000000" },
			},
		},
	}),
	options = {
		diagnostics = "nvim_lsp",
		separator_style = { "|", "\\" },
	},
})

vim.api.nvim_set_keymap("n", "<leader>q", ":bd<CR>", { noremap = true, silent = true })
vim.api.nvim_set_keymap("n", "<leader>gb", ":BufferLinePick<CR>", { noremap = true, silent = true })
