local trouble = require("trouble")

local opts = {
	auto_open = true,
	auto_close = false,
	auto_preview = true,
	auto_jump = true,
}

trouble.setup({
	cmd = "Trouble",
	opts = opts,
	keys = {},
})

vim.keymap.set("n", "<leader>tt", function()
	trouble.toggle("diagnostics")
end)

vim.api.nvim_create_autocmd("QuickFixCmdPost", {
	callback = function()
		vim.cmd([[Trouble qflist open]])
	end,
})
