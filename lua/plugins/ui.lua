return {
  -- Barra de estado
  { "nvim-lualine/lualine.nvim", opts = { theme = "tokyonight" } },

  -- Pestañas de buffers
  { "akinsho/bufferline.nvim",   version = "*",                  opts = {} },

  -- Árbol de archivos
  {
    "nvim-neo-tree/neo-tree.nvim",
    branch = "v3.x",
    dependencies = {
      "nvim-lua/plenary.nvim",
      "nvim-tree/nvim-web-devicons",
      "MunifTanjim/nui.nvim"
    },
    keys = {
      { "<leader>e", "<cmd>Neotree toggle<cr>", desc = "Explorador" }
    },
    opts = {
      filesystem = {
        filtered_items = {
          visible = false,
          hide_dotfiles = false,
        },
      },
      window = {
        width = 30,
      },
      default_component_configs = {
        indent = {
          indent_size = 2,
          padding = 1,
        },
        icon = {
          folder_closed = "",
          folder_open = "",
        },
        git_status = {
          symbols = {
            added     = "✚",
            modified  = "",
            deleted   = "✖",
            renamed   = "󰁕",
            untracked = "",
          },
        },
      },
    },
  },

  -- Búsqueda fuzzy
  {
    "nvim-telescope/telescope.nvim",
    dependencies = { "nvim-lua/plenary.nvim" },
    keys = {
      { "<leader>ff", "<cmd>Telescope find_files<cr>", desc = "Buscar archivos" },
      { "<leader>fg", "<cmd>Telescope live_grep<cr>",  desc = "Buscar texto" },
      { "<leader>fb", "<cmd>Telescope buffers<cr>",    desc = "Buffers" },
    },
  },

  -- Guías de indentación
  { "lukas-reineke/indent-blankline.nvim", main = "ibl",          opts = {} },

  -- Cierre automático de pares
  { "windwp/nvim-autopairs",               event = "InsertEnter", opts = {} },

  -- Indicadores de Git en el margen
  { "lewis6991/gitsigns.nvim",             opts = {} },

  -- Muestra atajos disponibles
  { "folke/which-key.nvim",                event = "VeryLazy",    opts = {} },

  {
    "folke/tokyonight.nvim",
    lazy = false,
    priority = 1000,
    config = function()
      require("tokyonight").setup({
        style = "night",
        transparent = true,

        styles = {
          sidebars = "transparent",
          floats = "transparent",
        },

        on_colors = function(colors)
          -- Fondo (IMPORTANTE para que no se vea apagado)
          colors.bg = "#0b1228"
          colors.bg_dark = "#0f1b3d"

          -- Tu paleta
          colors.blue = "#2f6bff"    -- azul eléctrico
          colors.cyan = "#00d4ff"    -- glow
          colors.purple = "#6a4cff"  -- morado
          colors.magenta = "#b266ff" -- lila
        end,

        on_highlights = function(hl, c)
          -- Cursor tipo energía
          hl.Cursor = {
            fg = "#000000",
            bg = "#00d4ff"
          }

          -- Colores de linktree
          hl.NeoTreeNormal = { bg = "#0f172a" }
          hl.NeoTreeNormalNC = { bg = "#0f172a" }
          hl.NeoTreeEndOfBuffer = { fg = "#0f172a" }

          -- Números de línea más visibles
          hl.LineNr = { fg = "#3b4261" }
          hl.CursorLineNr = { fg = "#00d4ff", bold = true }

          -- Comentarios más suaves
          hl.Comment = { fg = "#5a6a9c", italic = true }
        end,
      })

      vim.cmd("colorscheme tokyonight")
    end,
  },


}
