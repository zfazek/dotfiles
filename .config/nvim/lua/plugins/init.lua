return {
  {
    "stevearc/conform.nvim",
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
        lsp_fallback = true, -- Allow LSP to handle formatting if conform's formatter fails
      },
    },
    init = function()
      -- This creates the auto command to run format on save
      vim.api.nvim_create_autocmd({ "BufWritePre" }, {
        group = vim.api.nvim_create_augroup("ConformFormat", {}),
        callback = function(args)
          require("conform").format({ bufnr = args.buf, async = false })
        end,
      })
    end,
  },

  -- These are some examples, uncomment them if you want to see them work!
  {
    "neovim/nvim-lspconfig",
    config = function()
      require "configs.lspconfig"
    end,
  },

  {
    'mrcjkb/rustaceanvim',
    version = '^6', -- Recommended
    lazy = false, -- This plugin is already lazy
  },

  {
    'rust-lang/rust.vim',
    ft = "rust",
    init = function ()
      vim.g.rustfmt_autosave = 1
    end
  },

  {
    'saecki/crates.nvim',
    ft = {"toml"},
    config = function()
      require("crates").setup {
        completion = {
          cmp = {
            enabled = true
          },
        },
      }
      require('cmp').setup.buffer({
        sources = { { name = "crates" }}
      })
    end
  },

  -- test new blink
  -- { import = "nvchad.blink.lazyspec" },

  -- nvim-treesitter "main" needs Neovim 0.12 (vim.list); use the legacy branch on 0.11
  {
    "nvim-treesitter/nvim-treesitter",
    branch = "master",
    lazy = false,
    build = ":TSUpdate",
    config = function()
      require("nvim-treesitter.configs").setup {
        ensure_installed = { "bash", "lua", "luadoc", "printf", "vim", "vimdoc", "html", "css", "markdown", "markdown_inline", "rust", "toml" },
        highlight = { enable = true },
        indent = { enable = true },
      }
    end,
  },
}
