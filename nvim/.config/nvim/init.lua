vim.g.mapleader = " "
vim.g.maplocalleader = " "

require("config.options")
require("config.lazy")

local function cycle(cmd)
	return function()
		if vim.bo.filetype == "neo-tree" then
			vim.cmd("wincmd p")
		end
		vim.cmd(cmd)
	end
end
vim.keymap.set("n", "<S-l>", cycle("bnext"), { desc = "Next buffer" })
vim.keymap.set("n", "<S-h>", cycle("bprevious"), { desc = "Previous buffer" })

vim.opt.tabstop = 4
vim.opt.shiftwidth = 4
vim.opt.softtabstop = 4
vim.opt.expandtab = true
