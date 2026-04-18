return {
  -- Mason: LSPサーバーの自動インストール管理
  {
    "mason-org/mason.nvim",
    config = function()
      require("mason").setup()
    end,
  },
  {
    "mason-org/mason-lspconfig.nvim",
    dependencies = { "mason-org/mason.nvim" },
    config = function()
      require("mason-lspconfig").setup({
        ensure_installed = {
          "ts_ls",           -- TypeScript/JavaScript
          "gopls",           -- Go
          "pyright",         -- Python
          "rust_analyzer",   -- Rust
          "terraformls",     -- Terraform
          "lua_ls",          -- Lua
          "tailwindcss",     -- Tailwind CSS
        },
      })
    end,
  },

  -- 補完ソース (capabilities用)
  {
    "hrsh7th/cmp-nvim-lsp",
  },

  -- LSP設定 (vim.lsp.config API - Neovim 0.11+)
  {
    "neovim/nvim-lspconfig",
    event = { "BufReadPre", "BufNewFile" },
    dependencies = {
      "mason-org/mason.nvim",
      "mason-org/mason-lspconfig.nvim",
      "hrsh7th/cmp-nvim-lsp",
    },
    config = function()
      local capabilities = require("cmp_nvim_lsp").default_capabilities()

      -- 共通のon_attach
      local on_attach = function(_, bufnr)
        local map = function(keys, func, desc)
          vim.keymap.set("n", keys, func, { buffer = bufnr, desc = "LSP: " .. desc })
        end

        map("gd", vim.lsp.buf.definition, "定義へ移動")
        map("gD", vim.lsp.buf.declaration, "宣言へ移動")
        map("gr", vim.lsp.buf.references, "参照一覧")
        map("gi", vim.lsp.buf.implementation, "実装へ移動")
        map("gt", vim.lsp.buf.type_definition, "型定義へ移動")
        map("K", vim.lsp.buf.hover, "ホバー情報")
        map("<leader>ca", vim.lsp.buf.code_action, "コードアクション")
        map("<leader>rn", vim.lsp.buf.rename, "リネーム")
        map("<leader>f", function() vim.lsp.buf.format({ async = true }) end, "フォーマット")
        map("[d", vim.diagnostic.goto_prev, "前の診断へ")
        map("]d", vim.diagnostic.goto_next, "次の診断へ")
      end

      -- LspAttachイベントでキーマップ設定
      vim.api.nvim_create_autocmd("LspAttach", {
        callback = function(ev)
          on_attach(nil, ev.buf)
        end,
      })

      -- 各LSPサーバーの設定
      vim.lsp.config("ts_ls", {
        capabilities = capabilities,
      })

      vim.lsp.config("gopls", {
        capabilities = capabilities,
        settings = {
          gopls = {
            analyses = { unusedparams = true },
            staticcheck = true,
            gofumpt = true,
          },
        },
      })

      vim.lsp.config("pyright", {
        capabilities = capabilities,
      })

      vim.lsp.config("rust_analyzer", {
        capabilities = capabilities,
        settings = {
          ["rust-analyzer"] = {
            checkOnSave = { command = "clippy" },
          },
        },
      })

      vim.lsp.config("terraformls", {
        capabilities = capabilities,
      })

      vim.lsp.config("lua_ls", {
        capabilities = capabilities,
        settings = {
          Lua = {
            runtime = { version = "LuaJIT" },
            workspace = {
              checkThirdParty = false,
              library = { vim.env.VIMRUNTIME },
            },
          },
        },
      })

      vim.lsp.config("tailwindcss", {
        capabilities = capabilities,
      })

      -- LSPサーバーを有効化
      vim.lsp.enable({
        "ts_ls",
        "gopls",
        "pyright",
        "rust_analyzer",
        "terraformls",
        "lua_ls",
        "tailwindcss",
      })

      -- 診断表示の設定
      vim.diagnostic.config({
        virtual_text = { spacing = 4, prefix = "●" },
        signs = true,
        underline = true,
        update_in_insert = false,
      })
    end,
  },
}
