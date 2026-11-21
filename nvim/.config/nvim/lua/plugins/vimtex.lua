return {
	{
		"lervag/vimtex",
		lazy = false, -- vimtex lazy-loads itself, don't fight it
		init = function()
			vim.g.vimtex_view_method = "zathura"
			vim.g.vimtex_compiler_method = "latexmk"
			-- force XeLaTeX for every file (fontspec needs it)
			vim.g.vimtex_compiler_latexmk_engines = { _ = "-xelatex" }
		end,
	},
}
