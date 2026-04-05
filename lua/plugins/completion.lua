return {
  {
    "hrsh7th/nvim-cmp",
    event = "InsertEnter",
    dependencies = {
      "hrsh7th/cmp-nvim-lsp",   -- fuente: LSP
      "hrsh7th/cmp-buffer",     -- fuente: palabras del buffer
      "hrsh7th/cmp-path",       -- fuente: rutas de archivos
      "L3MON4D3/LuaSnip",       -- motor de snippets
      "saadparwaiz1/cmp_luasnip",
      "rafamadriz/friendly-snippets",
    },
    config = function()
      local cmp = require("cmp")
      local luasnip = require("luasnip")
      require("luasnip.loaders.from_vscode").lazy_load()

      cmp.setup({
        snippet = {
          expand = function(args) luasnip.lsp_expand(args.body) end,
        },
        mapping = cmp.mapping.preset.insert({
          ["<C-Space>"] = cmp.mapping.complete(),
          ["<CR>"]      = cmp.mapping.confirm({ select = true }),
          ["<Tab>"]     = cmp.mapping(function(fallback)
            if cmp.visible() then cmp.select_next_item()
            elseif luasnip.expand_or_jumpable() then luasnip.expand_or_jump()
            else fallback() end
          end, { "i", "s" }),
        }),
        sources = cmp.config.sources({
          { name = "nvim_lsp" },
          { name = "luasnip" },
          { name = "buffer" },
          { name = "path" },
        }),
      })
    end,
  },

  -- Formateador automático al guardar
  {
    "stevearc/conform.nvim",
    opts = {
      format_on_save = { lsp_fallback = true },
      formatters_by_ft = {
        python     = { "black" },
        javascript = { "prettier" },
        typescript = { "prettier" },
        lua        = { "stylua" },
      },
    },
  },
}
