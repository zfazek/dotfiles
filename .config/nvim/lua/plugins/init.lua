return {
  {
    "stevearc/conform.nvim",
    event = "BufWritePre",
    -- Optional: If you don't have a separate conform.nvim setup, you can place this config here
    opts = {
      formatters_by_ft = {
        -- Add or ensure 'rust' is listed here
        rust = { "rustfmt" }, -- conform will look for the 'rustfmt' command
        lua = { "stylua" },
        -- ... other filetypes
      },
      format_on_save = {
        timeout_ms = 500,
        lsp_format = "fallback", -- use LSP if no conform formatter is available
      },
    },
  },

  -- These are some examples, uncomment them if you want to see them work!
  {
    "neovim/nvim-lspconfig",
    config = function()
      require "configs.lspconfig"
    end,
  },

  {
    "mrcjkb/rustaceanvim",
    version = "^9", -- needs Neovim 0.12+
    lazy = false, -- This plugin is already lazy
  },

  {
    "saecki/crates.nvim",
    ft = { "toml" },
    config = function()
      require("crates").setup {
        completion = {
          cmp = {
            enabled = true,
          },
        },
      }
      require("cmp").setup.buffer {
        sources = { { name = "crates" } },
      }
    end,
  },

  -- test new blink
  -- { import = "nvchad.blink.lazyspec" },

  -- keep "master": NvChad's treesitter config uses its API, and "main" needs the tree-sitter CLI
  {
    "nvim-treesitter/nvim-treesitter",
    branch = "master",
    lazy = false,
    build = ":TSUpdate",
    config = function()
      require("nvim-treesitter.configs").setup {
        ensure_installed = {
          "bash",
          "lua",
          "luadoc",
          "printf",
          "vim",
          "vimdoc",
          "html",
          "css",
          "markdown",
          "markdown_inline",
          "rust",
          "toml",
        },
        highlight = { enable = true },
        indent = { enable = true },
      }
    end,
  },
}
