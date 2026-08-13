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

vim.keymap.set("n", "<leader>qe", function()
	vim.diagnostic.setqflist({
		severity = {
			min = vim.diagnostic.severity.WARN,
		},
	})
end, { desc = "Send LSP warnings/errors to quickfix" })
