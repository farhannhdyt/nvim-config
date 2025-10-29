return {
  -- Mason: installer untuk LSP, DAP, linters, formatters
  {
    "williamboman/mason.nvim",
    config = true,
  },

  -- Integrasi mason dengan lspconfig
  {
    "williamboman/mason-lspconfig.nvim",
    dependencies = { "neovim/nvim-lspconfig" },
    config = function()
      require("mason-lspconfig").setup({
        ensure_installed = {
          "ts_ls",        -- TypeScript / JavaScript
          "html",         -- HTML
          "cssls",        -- CSS
          "tailwindcss",  -- Tailwind CSS
          "prismals",     -- Prisma
          "jsonls",       -- JSON
          "lua_ls"        -- Lua (untuk konfigurasi Neovim sendiri)
        },
      })
    end,
  },

  -- LSP config utama
  {
    "neovim/nvim-lspconfig",
    config = function()
      local lspconfig = require("lspconfig")

      -- Function untuk keybind LSP
      local on_attach = function(_, bufnr)
        local opts = { buffer = bufnr, silent = true }
        local keymap = vim.keymap.set
        keymap("n", "gd", vim.lsp.buf.definition, opts)
        keymap("n", "K", vim.lsp.buf.hover, opts)
        keymap("n", "<leader>rn", vim.lsp.buf.rename, opts)
        keymap("n", "<leader>ca", vim.lsp.buf.code_action, opts)
        keymap("n", "[d", vim.diagnostic.goto_prev, opts)
        keymap("n", "]d", vim.diagnostic.goto_next, opts)
      end

      -- Default capabilities (untuk nvim-cmp)
      local capabilities = require("cmp_nvim_lsp").default_capabilities()

      -- Setup masing-masing LSP
      lspconfig.ts_ls.setup({ on_attach = on_attach, capabilities = capabilities })
      lspconfig.html.setup({ on_attach = on_attach, capabilities = capabilities })
      lspconfig.cssls.setup({ on_attach = on_attach, capabilities = capabilities })
      lspconfig.tailwindcss.setup({ on_attach = on_attach, capabilities = capabilities })
      lspconfig.prismals.setup({ on_attach = on_attach, capabilities = capabilities })
      lspconfig.jsonls.setup({ on_attach = on_attach, capabilities = capabilities })

      -- Lua (untuk konfigurasi Neovim sendiri)
      lspconfig.lua_ls.setup({
        on_attach = on_attach,
        capabilities = capabilities,
        settings = {
          Lua = {
            diagnostics = { globals = { "vim" } },
          },
        },
      })
    end,
  },
}

