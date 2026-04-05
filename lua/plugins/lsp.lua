return {
  -- Mason: instalador de servidores LSP
  {
    "williamboman/mason.nvim",
    opts = {},
  },

  -- Puente Mason <-> lspconfig (sigue funcionando en v3)
  {
    "williamboman/mason-lspconfig.nvim",
    opts = {
      ensure_installed = {
        "lua_ls",
        "ts_ls",
        "pyright",
        "html",
        "cssls",
      },
    },
  },

  -- nvim-lspconfig v3: usar vim.lsp.config en lugar de require('lspconfig')
  {
    "neovim/nvim-lspconfig",
    config = function()
      -- Configuración de cada servidor con la nueva API
      vim.lsp.config("lua_ls", {})
      vim.lsp.config("ts_ls", {})
      vim.lsp.config("pyright", {})
      vim.lsp.config("html", {})
      vim.lsp.config("cssls", {})

      -- Habilitar todos los servidores configurados
      vim.lsp.enable({ "lua_ls", "ts_ls", "pyright", "html", "cssls" })

      -- Atajos al conectar cualquier LSP
      vim.api.nvim_create_autocmd("LspAttach", {
        callback = function(args)
          local opts = { buffer = args.buf }
          vim.keymap.set("n", "gd", vim.lsp.buf.definition, vim.tbl_extend("force", opts, { desc = "Ir a definición" }))
          vim.keymap.set("n", "K", vim.lsp.buf.hover, vim.tbl_extend("force", opts, { desc = "Documentación" }))
          vim.keymap.set("n", "<leader>rn", vim.lsp.buf.rename, vim.tbl_extend("force", opts, { desc = "Renombrar" }))
          vim.keymap.set("n", "<leader>ca", vim.lsp.buf.code_action,
            vim.tbl_extend("force", opts, { desc = "Acciones de código" }))
          vim.keymap.set("n", "gr", vim.lsp.buf.references, vim.tbl_extend("force", opts, { desc = "Referencias" }))
        end,
      })
    end,
  },

  -- Treesitter
  {
    "nvim-treesitter/nvim-treesitter",
    build = ":TSUpdate",
    opts = {
      ensure_installed = { "lua", "python", "javascript", "typescript", "html", "css", "json", "bash" },
      highlight        = { enable = true },
      indent           = { enable = true },
    },
  },

  -- Lista de errores/diagnósticos
  {
    "folke/trouble.nvim",
    keys = { { "<leader>xx", "<cmd>Trouble diagnostics toggle<cr>", desc = "Lista de errores" } },
    opts = {},
  },
}
