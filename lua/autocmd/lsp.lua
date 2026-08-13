vim.api.nvim_create_autocmd('LspAttach', {
	callback = function(args)
		local client = vim.lsp.get_client_by_id(args.data.client_id)
		if not client then return end

		-- autoformatting on write if supported by lsp
		local formatting_supported = client:supports_method("textDocument/formatting")
		if formatting_supported then
			vim.api.nvim_create_autocmd("BufWritePre", {
				buffer = args.buf,
				callback = function()
					vim.lsp.buf.format({ bufnr = args.buf, id = client.id })
				end
			})
		end

		vim.api.nvim_create_autocmd("BufWritePost",
			{
				buffer = args.buf,
				callback = function()
					vim.diagnostic.setqflist({
						severity = {
							min = vim.diagnostic.severity.WARN,
						},
					})
				end -- end callback
			})
	end
})

vim.cmd("set completeopt+=noselect")
