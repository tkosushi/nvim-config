-- ===========================================
-- Neovim Configuration
-- ===========================================

-- Leader key (Spaceキー)
vim.g.mapleader = " "
vim.g.maplocalleader = " "

-- ===========================================
-- 基本設定
-- ===========================================
local opt = vim.opt

-- 行番号
opt.number = true
opt.relativenumber = true

-- インデント
opt.tabstop = 2
opt.shiftwidth = 2
opt.expandtab = true
opt.smartindent = true

-- 検索
opt.ignorecase = true
opt.smartcase = true
opt.hlsearch = true
opt.incsearch = true

-- 表示
opt.termguicolors = true
opt.signcolumn = "yes"
opt.cursorline = true
opt.scrolloff = 8
opt.wrap = false

-- ファイル
opt.swapfile = false
opt.backup = false
opt.undofile = true

-- 補完
opt.completeopt = { "menu", "menuone", "noselect" }

-- クリップボード (システムクリップボードと共有)
opt.clipboard = "unnamedplus"

-- 分割
opt.splitbelow = true
opt.splitright = true

-- ===========================================
-- キーマップ
-- ===========================================
local keymap = vim.keymap.set

-- ウィンドウ間移動
keymap("n", "<C-h>", "<C-w>h", { desc = "左のウィンドウへ" })
keymap("n", "<C-j>", "<C-w>j", { desc = "下のウィンドウへ" })
keymap("n", "<C-k>", "<C-w>k", { desc = "上のウィンドウへ" })
keymap("n", "<C-l>", "<C-w>l", { desc = "右のウィンドウへ" })

-- ハイライト消去
keymap("n", "<Esc>", "<cmd>nohlsearch<CR>", { desc = "検索ハイライト消去" })

-- バッファ移動
keymap("n", "<S-h>", "<cmd>bprevious<CR>", { desc = "前のバッファ" })
keymap("n", "<S-l>", "<cmd>bnext<CR>", { desc = "次のバッファ" })

-- バッファを閉じる
keymap("n", "<leader>x", function()
  local bufs = vim.tbl_filter(function(b)
    return vim.bo[b].buflisted
  end, vim.api.nvim_list_bufs())
  if #bufs <= 1 then
    vim.cmd("enew | bd #")
  else
    vim.cmd("bp | bd #")
  end
end, { desc = "バッファを閉じる" })

-- ビジュアルモードでインデント維持
keymap("v", "<", "<gv")
keymap("v", ">", ">gv")

-- 行の移動
keymap("v", "J", ":m '>+1<CR>gv=gv", { desc = "選択行を下に移動" })
keymap("v", "K", ":m '<-2<CR>gv=gv", { desc = "選択行を上に移動" })

-- 挿入モード脱出
keymap("i", "jj", "<Esc>", { desc = "挿入モードを抜ける" })

-- ===========================================
-- プラグインマネージャ (lazy.nvim)
-- ===========================================
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.loop.fs_stat(lazypath) then
  vim.fn.system({
    "git",
    "clone",
    "--filter=blob:none",
    "https://github.com/folke/lazy.nvim.git",
    "--branch=stable",
    lazypath,
  })
end
vim.opt.rtp:prepend(lazypath)

require("lazy").setup("plugins", {
  change_detection = { notify = false },
})

