-- nvim-lspconfig
return {
  {
    "neovim/nvim-lspconfig",
    name = "lspconfig",
    config = function()
        require("config.lsp") -- specify folder and file to get config from.
        require("autocmd.lsp") -- autocmds
    end
  },
}