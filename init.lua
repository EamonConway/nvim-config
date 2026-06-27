vim.g.mapleader = " "
vim.g.maplocalleader = " "

require("config.lazy")

vim.opt.number = true
vim.opt.relativenumber = true

vim.keymap.set("n", "K", vim.lsp.buf.hover, {
	desc = "Hover documentation",
})
