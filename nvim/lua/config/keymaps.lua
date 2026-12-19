-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here

vim.keymap.set("v", "K", ":m '<-2<CR>gv=gv", { desc = "Move line up" })
vim.keymap.set("v", "J", ":m '>+1<CR>gv=gv", { desc = "Move line down" })
vim.keymap.set("x", "<leader>p", "\"_dP", { desc = "Past without affecting the buffer" })
vim.keymap.set("i", "<C-c>", "<Esc>")
vim.keymap.set("t", "<C-x>", "<C-\\><C-N>", { desc = "Switch to normal mode" })
vim.keymap.set({"n", "t"}, "<M-t>", "<cmd>ToggleTerm direction=float<CR>", { desc = "Toggle float terminal" })
