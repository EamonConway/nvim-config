-- lsp configurations
require("lsp.clangd")
require("lsp.air")
require("lsp.lua")

vim.diagnostic.config({
	virtual_text = true,
	signs = true,
	underline = true,
	update_in_insert = false,
	severity_sort = true,
})
