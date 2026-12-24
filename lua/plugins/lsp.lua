return {
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        emmylua_ls = {
          settings = {
            emmylua = {
              hint = {
                enable = true,
                localHint = true,
                paramHint = true,
                indexHint = true,
                overrideHint = true,
                metaCallHint = true,
              },
            },
          },
        },
      },
    },
  },
}
