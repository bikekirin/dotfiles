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
  local lazyrepo = "https://github.com/folke/lazy.nvim.git"
  local out = vim.fn.system({ "git", "clone", "--filter=blob:none", "--branch=stable", lazyrepo, lazypath })
  if vim.v.shell_error ~= 0 then
    vim.api.nvim_echo({
      { "lazy.nvim のクローンに失敗しました:\n", "ErrorMsg" },
      { out, "WarningMsg" },
      { "\n何かキーを押すと終了します..." },
    }, true, {})
    vim.fn.getchar()
    os.exit(1)
  end
end

vim.opt.rtp:prepend(lazypath)

-- プラグイン設定（lua/plugins/ 配下のモジュールを自動ロード）
require("lazy").setup({
  { import = "plugins" },
})
