-- 基本設定
vim.keymap.set('i', 'jj', '<Esc>', { silent = true })

vim.opt.number = true
vim.opt.relativenumber = true

-- リーダーキー
vim.g.mapleader = " "
vim.g.maplocalleader = " "

-- LSP設定（Pyright）
vim.lsp.config("pyright", {
  cmd = { "pyright-langserver", "--stdio" },
  filetypes = { "python" },
  root_markers = {
    "pyproject.toml",
    "setup.py",
    "setup.cfg",
    "requirements.txt",
    ".git",
  },
})

vim.lsp.enable("pyright")

-- lazy.nvim
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"

if not vim.uv.fs_stat(lazypath) then
  error("lazy.nvim が見つかりません")
end

vim.opt.rtp:prepend(lazypath)

-- プラグイン設定（lua/plugins/ 配下のモジュールを自動ロード）
require("lazy").setup({
  { import = "plugins" },
})
