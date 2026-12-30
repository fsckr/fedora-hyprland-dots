-- Minimal Neovim config that follows the DMS (matugen) theme live.
-- DMS writes ~/.config/nvim/colors/dms.lua + lua/lualine/themes/dms.lua on every
-- theme change; base46 (AvengeMedia) renders them and hot-reloads.

local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.uv.fs_stat(lazypath) then
  vim.fn.system({ "git", "clone", "--filter=blob:none",
    "https://github.com/folke/lazy.nvim.git", "--branch=stable", lazypath })
end
vim.opt.rtp:prepend(lazypath)

vim.g.mapleader = " "
vim.opt.termguicolors = true
vim.opt.number = true

require("lazy").setup({
  { "AvengeMedia/base46", lazy = false, priority = 1000, opts = {} },
  { "nvim-lualine/lualine.nvim", opts = { options = { theme = "dms" } } },
}, { ui = { border = "rounded" } })

-- colors/dms.lua appears after DMS has run its Neovim template at least once
if not pcall(vim.cmd.colorscheme, "dms") then
  vim.notify("DMS colorscheme not generated yet: restart dms.service", vim.log.levels.WARN)
end
