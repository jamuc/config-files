-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here

-- Exit insert mode with "fd" pressed in quick succession
vim.keymap.set("i", "fd", "<Esc>", { desc = "Exit insert mode" })
