-- Bootstrap lazy.nvim
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not (vim.uv or vim.loop).fs_stat(lazypath) then
	local lazyrepo = "https://github.com/folke/lazy.nvim.git"
	local out = vim.fn.system({ "git", "clone", "--filter=blob:none", "--branch=stable", lazyrepo, lazypath })
	if vim.v.shell_error ~= 0 then
		vim.api.nvim_echo({
			{ "Failed to clone lazy.nvim:\n", "ErrorMsg" },
			{ out, "WarningMsg" },
			{ "\nPress any key to exit..." },
		}, true, {})
		vim.fn.getchar()
		os.exit(1)
	end
end
vim.opt.rtp:prepend(lazypath)

-- Setup lazy.nvim
require("lazy").setup({
	spec = {
		-- Theme
		{ "rose-pine/neovim", name = "rose-pine" },
		{ "catppuccin/nvim", name = "catppuccin", priority = 1000 },
		{ "rebelot/kanagawa.nvim", name = "kanagawa", priority = 1000 },

		-- Cheating
		{ "github/copilot.vim" },

		{ "nvim-telescope/telescope.nvim", tag = "0.1.8", dependencies = { "nvim-lua/plenary.nvim" } },
		{ "nvim-telescope/telescope-live-grep-args.nvim", version = "^1.0.0" },
		{ "nvim-telescope/telescope-fzf-native.nvim", build = "make" },
		{ "nvim-treesitter/nvim-treesitter", build = ":TSUpdate" },
		{ "nvim-treesitter/nvim-treesitter-context" },
		{ "mbbill/undotree" },

		-- LSP Support
		{
			"neovim/nvim-lspconfig",
			dependencies = {
				{
					"j-hui/fidget.nvim",
					"williamboman/mason.nvim",
					"williamboman/mason-lspconfig.nvim",
					"hrsh7th/nvim-cmp",
					"hrsh7th/cmp-nvim-lsp",
					"hrsh7th/cmp-buffer",
					"hrsh7th/cmp-path",
					"hrsh7th/cmp-cmdline",
				},
				{
					"windwp/nvim-autopairs",
					opts = {
						fast_wrap = {},
						disable_filetype = { "TelescopePrompt", "vim" },
					},
					config = function(_, opts)
						require("nvim-autopairs").setup(opts)

						-- setup cmp for autopairs
						local cmp_autopairs = require("nvim-autopairs.completion.cmp")
						require("cmp").event:on("confirm_done", cmp_autopairs.on_confirm_done())
					end,
				},
				-- luasnip
				{
					"L3MON4D3/LuaSnip",
					-- follow latest release.
					version = "v2.*", -- Replace <CurrentMajor> by the latest released major (first number of latest release)
					-- install jsregexp (optional!).
					build = "make install_jsregexp",

					dependencies = { "rafamadriz/friendly-snippets" },
					config = function()
						require("luasnip.loaders.from_vscode").lazy_load()
					end,
				},
			},
		},

		-- File Manager
		{
			"nvim-tree/nvim-tree.lua",
			dependencies = { "nvim-tree/nvim-web-devicons" },
			cmd = { "NvimTreeToggle", "NvimTreeFocus" },
			lazy = false,
		},

		-- Git
		{ "tpope/vim-fugitive" },
		{ "lewis6991/gitsigns.nvim" },

		-- Diagnostics
		{ "folke/trouble.nvim" },

		-- Editor
		{ "stevearc/conform.nvim" },
		{ "nvim-lualine/lualine.nvim", dependencies = { "nvim-tree/nvim-web-devicons" } },
		{ "akinsho/toggleterm.nvim", version = "*", opts = {} },
		{ "akinsho/bufferline.nvim", version = "*", dependencies = "nvim-tree/nvim-web-devicons" },
		{ "numToStr/Comment.nvim" },
		{ "petertriho/nvim-scrollbar" },
		{ "kevinhwang91/nvim-hlslens" },
		{ "jake-stewart/multicursor.nvim", branch = "1.0" },
		{ "lewis6991/hover.nvim" },
		{
			"lukas-reineke/indent-blankline.nvim",
			main = "ibl",
			---@module "ibl"
			---@type ibl.config
			opts = {},
		},

		{
			"MeanderingProgrammer/render-markdown.nvim",
			dependencies = { "nvim-treesitter/nvim-treesitter", "echasnovski/mini.nvim" }, -- if you use the mini.nvim suite
			-- dependencies = { 'nvim-treesitter/nvim-treesitter', 'echasnovski/mini.icons' }, -- if you use standalone mini plugins
			-- dependencies = { 'nvim-treesitter/nvim-treesitter', 'nvim-tree/nvim-web-devicons' }, -- if you prefer nvim-web-devicons
			---@module 'render-markdown'
			---@type render.md.UserConfig
			opts = {},
		},
	},
	install = {},
	checker = { enabled = true },
})
