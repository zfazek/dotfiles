-- lua/custom/plugins/init.lua

return {
  -- (Your other custom plugins here)

  -- Example of how to ensure lspconfig loads and configures rust_analyzer
  {
    "neovim/nvim-lspconfig",
    config = function()
      -- Load the default NvChad LSP setup first
      require("plugins.configs.lspconfig")

      local lspconfig = require('lspconfig')
      local mason_lspconfig = require('mason-lspconfig')

      -- Ensure that rust_analyzer is set up to use Mason's installed binary
      mason_lspconfig.setup_handlers {
        -- This ensures that Mason handles the basic setup for all LSPs
        -- including rust_analyzer, making sure it uses the correct path.
        -- We then override or add specific rust_analyzer settings below.
        function(server_name)
          lspconfig[server_name].setup {}
        end,
      }

      -- *** Custom rust-analyzer settings (if needed) ***
      lspconfig.rust_analyzer.setup {
        -- You can place your specific rust_analyzer settings here.
        -- For example, enabling workspace diagnostics:
        settings = {
          ["rust-analyzer"] = {
            cargo = {
              allFeatures = true,
            },
            checkOnSave = {
              command = "clippy", -- Use clippy for better warnings/lints
            },
          },
        },
      }
    end,
  },
}
