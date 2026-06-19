require('nvim-treesitter').install({ 'cpp', 'rust', 'javascript', 'zig', 'lua' })

vim.api.nvim_create_autocmd('FileType', {
	pattern = { '<filetype>' },
	callback = function() vim.treesitter.start() end,
})
