require("catppuccin").setup({
	flavour = "mocha", -- latte, frappe, macchiato, mocha
	background = { -- :h background
		light = "latte",
		dark = "mocha",
	},
	transparent_background = false, -- disables setting the background color.
	show_end_of_buffer = false, -- shows the '~' characters after the end of buffers
	term_colors = true, -- sets terminal colors (e.g. `g:terminal_color_0`)
	dim_inactive = {
		enabled = false, -- dims the background color of inactive window
		shade = "dark",
		percentage = 0.15, -- percentage of the shade to apply to the inactive window
	},
	no_italic = false, -- Force no italic
	no_bold = false, -- Force no bold
	no_underline = false, -- Force no underline
	styles = { -- Handles the styles of general hi groups (see `:h highlight-args`):
		comments = { "italic" }, -- Change the style of comments
		conditionals = { "bold" },
		loops = { "bold" },
		functions = { "bold" },
		keywords = { "italic" },
		strings = {},
		variables = {},
		numbers = {},
		booleans = {},
		properties = {},
		types = {},
		operators = {},
		-- miscs = {}, -- Uncomment to turn off hard-coded styles
	},
	color_overrides = {},
	custom_highlights = {},
	default_integrations = true,
	integrations = {
		cmp = true,
		gitsigns = true,
		nvimtree = true,
		treesitter = true,
		notify = false,
		mini = {
			enabled = true,
			indentscope_color = "",
		},
		-- For more plugins integrations please scroll down (https://github.com/catppuccin/nvim#integrations)
	},
})
--
--setup must be called before loading
vim.cmd([[colorscheme catppuccin]])
-- --
-- -- require("tokyonight").setup({
-- -- 	style = "night",
-- -- })
--
-- -- require("rose-pine").setup({
-- -- 	variant = "moon",
-- -- 	priority = 2000,
-- -- 	styles = {
-- -- 		bold = true,
-- -- 		italic = true,
-- -- 		transparency = false,
-- -- 	},
-- -- 	palette = {
-- -- 		main = {
-- -- 			pine = "#d9adff",
-- -- 			foam = "#b1deca",
-- -- 		},
-- -- 		moon = {
-- -- 			base = "#191919",
-- -- 			overlay = "#26233a",
-- -- 		},
-- -- 	},
-- -- 	highlight_groups = {
-- -- 		WinSeparator = { fg = "#171624", bg = "None" },
-- -- 	},
-- -- })
-- --
-- -- vim.cmd(string.format("autocmd ColorScheme * hi NvimTreeNormal guibg=%s", "#141414"))
-- --
-- -- vim.cmd("colorscheme rose-pine")
-- -- vim.cmd([[colorscheme tokyonight]]
-- --
--
-- -- Default options:
-- -- require("kanagawa").setup({
-- -- 	compile = false, -- enable compiling the colorscheme
-- -- 	undercurl = true, -- enable undercurls
-- -- 	commentStyle = { italic = true },
-- -- 	functionStyle = {},
-- -- 	keywordStyle = { italic = true },
-- -- 	statementStyle = { bold = true },
-- -- 	typeStyle = {},
-- -- 	transparent = false, -- do not set background color
-- -- 	dimInactive = false, -- dim inactive window `:h hl-NormalNC`
-- -- 	terminalColors = true, -- define vim.g.terminal_color_{0,17}
-- -- 	colors = { -- add/modify theme and palette colors
-- -- 		palette = {},
-- -- 		theme = { wave = {}, lotus = {}, dragon = {}, all = {} },
-- -- 	},
-- -- 	overrides = function(colors) -- add/modify highlights
-- -- 		return {}
-- -- 	end,
-- -- 	theme = "lotus", -- Load "wave" theme
-- -- 	background = { -- map the value of 'background' option to a theme
-- -- 		dark = "lotus", -- try "lotus" !
-- -- 		light = "lotus",
-- -- 	},
-- -- })
-- --
-- -- -- setup must be called before loading
-- -- vim.cmd("colorscheme kanagawa")
