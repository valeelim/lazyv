require("telescope").setup({
	shorten_path = true,
	extensions = {
		fzf = {
			fuzzy = true,
			override_file_sorter = true,
			override_generic_sorter = true,
			case_mode = "smart_case",
		},
	},
})

local builtin = require("telescope.builtin")
vim.keymap.set("n", "<leader>pf", builtin.find_files, { desc = "Telescope find files" })
vim.keymap.set("n", "<C-p>", builtin.git_files, { desc = "Telescope find git files in repository" })
vim.keymap.set("n", "<leader>pw", function()
	builtin.grep_string({})
end)
vim.keymap.set("n", "<leader>ps", function()
	builtin.live_grep({})
end)
vim.keymap.set("n", "<leader>/", function()
	require("telescope.builtin").current_buffer_fuzzy_find(require("telescope.themes").get_dropdown({
		winblend = 10,
		previewer = true,
		layout_config = { width = 0.7 },
	}))
end, { desc = "[/] Fuzzily search in current buffer" })

vim.keymap.set("n", "<leader>fg", function()
	require("telescope").extensions.live_grep_args.live_grep_args()
end)

require("telescope").load_extension("fzf")
require("telescope").load_extension("fidget")
require("telescope").load_extension("live_grep_args")

vim.keymap.set("n", "<leader>f", function()
	require("telescope").extensions.fidget.fidget()
end)
