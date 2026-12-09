-- The "replace VS Code" pack
return {
	-- shows available keys after <leader> etc.
	{ "folke/which-key.nvim", event = "VeryLazy", opts = {} },

	-- tabs for buffers, like VS Code's editor tabs
	{
		"akinsho/bufferline.nvim",
		version = "*",
		event = "VeryLazy",
		dependencies = { "nvim-tree/nvim-web-devicons" },
		opts = {
			options = {
				diagnostics = "nvim_lsp",
				offsets = { { filetype = "neo-tree", text = "Explorer", separator = true } },
			},
		},
	},

	{
		"echasnovski/mini.bufremove",
		keys = {
			{
				"<leader>bd",
				function()
					require("mini.bufremove").delete(0, false)
				end,
				desc = "Close buffer",
			},
		},
	},

	-- auto-close brackets/quotes, and HTML/TSX tags
	{ "windwp/nvim-autopairs", event = "InsertEnter", opts = {} },
	{ "windwp/nvim-ts-autotag", event = "InsertEnter", opts = {} },

	-- indent guides
	{ "lukas-reineke/indent-blankline.nvim", main = "ibl", event = "BufReadPost", opts = {} },

	-- integrated terminal: Ctrl+` (or <leader>t)
	{
		"akinsho/toggleterm.nvim",
		version = "*",
		keys = {
			{ "<C-`>", "<cmd>ToggleTerm direction=horizontal size=15<CR>", mode = { "n", "t" }, desc = "Terminal" },
			{ "<leader>t", "<cmd>ToggleTerm direction=horizontal size=15<CR>", desc = "Terminal" },
		},
		opts = {},
	},

	-- "Problems" panel
	{
		"folke/trouble.nvim",
		cmd = "Trouble",
		keys = {
			{ "<leader>xx", "<cmd>Trouble diagnostics toggle<CR>", desc = "Problems (workspace)" },
			{ "<leader>xb", "<cmd>Trouble diagnostics toggle filter.buf=0<CR>", desc = "Problems (buffer)" },
			{ "<leader>xs", "<cmd>Trouble symbols toggle<CR>", desc = "Outline" },
		},
		opts = {},
	},

	-- project-wide search & replace (VS Code Ctrl+Shift+H); needs ripgrep
	{
		"MagicDuck/grug-far.nvim",
		cmd = "GrugFar",
		keys = { { "<leader>sR", "<cmd>GrugFar<CR>", desc = "Search & replace project" } },
		opts = {},
	},

	-- restore your session per folder
	{
		"folke/persistence.nvim",
		event = "BufReadPre",
		opts = {},
		keys = {
			{
				"<leader>qs",
				function()
					require("persistence").load()
				end,
				desc = "Restore session",
			},
			{
				"<leader>ql",
				function()
					require("persistence").load({ last = true })
				end,
				desc = "Restore last session",
			},
		},
	},
}
