return {
  {
    "nvim-treesitter/nvim-treesitter",
    build = function()
      require("nvim-treesitter").install({
        "typescript", "tsx", "javascript", "go", "gomod", "gosum",
        "python", "rust", "terraform", "hcl",
        "html", "css", "graphql",
        "json", "yaml", "toml", "markdown", "markdown_inline",
        "lua", "bash", "dockerfile", "gitignore", "sql",
        "vim", "vimdoc", "regex",
      })
    end,
    config = function()
      -- Treesitter ベースのハイライトとインデントを有効化
      vim.treesitter.start = vim.treesitter.start or function() end

      -- ファイルタイプごとにtreesitterを有効化するautocmd
      vim.api.nvim_create_autocmd("FileType", {
        pattern = {
          "typescript", "typescriptreact", "javascript", "javascriptreact",
          "go", "gomod", "gosum",
          "python", "rust", "terraform", "hcl",
          "html", "css", "graphql",
          "json", "yaml", "toml", "markdown",
          "lua", "bash", "sh", "dockerfile",
          "sql", "vim",
        },
        callback = function(ev)
          pcall(vim.treesitter.start, ev.buf)
        end,
      })
    end,
  },
}
