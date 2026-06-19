  local config = {
    settings = {
      Lua = {
        runtime = {
          version = 'LuaJIT',
        },
        workspace = {
          library = {
            vim.env.VIMRUNTIME,
          }
        },
      },
    },
  }

  vim.lsp.config('lua_ls', config)
  vim.lsp.enable('lua_ls')
