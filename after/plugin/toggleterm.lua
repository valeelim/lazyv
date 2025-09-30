require("toggleterm").setup({
	highlights = require("rose-pine.plugins.toggleterm"),
	size = 5,
	open_mapping = [[<c-\>]],
	shell = "/bin/zsh",
	direction = "float",
	float_opts = {
		border = "single",
		width = 150,
		height = 20,
		zindex = 100,
	},
})
