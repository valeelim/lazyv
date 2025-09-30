require("hlslens").setup({
	nearest_only = true,
	calm_down = false,
	float_shadow_blend = 100,
})

require("scrollbar.handlers.search").setup({
	handlers = { search = true },
})

local kopts = { noremap = true, silent = true }
vim.api.nvim_set_keymap("n", "*", [[*<Cmd>lua require('hlslens').start()<CR>]], kopts)
vim.api.nvim_set_keymap("n", "<leader>l", "<Cmd>noh<CR>", kopts)
