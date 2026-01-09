-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here

-- Shorten function name
-- local keymap = vim.keymap.set

local function opts(desc)
  return { noremap = true, silent = true, desc = desc }
end

-- remap ESC in visual and insert mode
vim.keymap.set("i", "jk", "<ESC>", opts("Escape"))
vim.keymap.set("v", "jk", "<ESC>", opts("Escape"))

-- -- split resize
vim.keymap.set("n", "<C-H>", ":vertical resize -5<CR>", opts("Resize Window Left"))
vim.keymap.set("n", "<C-J>", ":resize -5<CR>", opts("Resize Window Down"))
vim.keymap.set("n", "<C-K>", ":resize +5<CR>", opts("Resize Window Up"))
vim.keymap.set("n", "<C-L>", ":vertical resize +5<CR>", opts("Resize Window Right"))

-- enable . command in visual mode
vim.keymap.set("v", ".", ":normal .<cr>", opts("Repeat command"))

-- when pasting in visual, keep previous clipboard
vim.keymap.set("v", "p", 'p:let @+=@0<CR>:let @"=@0<CR>', opts("Previous clipboard"))

-- Set vertical split
vim.keymap.set("n", "<leader>\\", "<cmd>vsplit<CR>", opts("Vertical split"))

-- Scroll faster, 3 lines at the time
vim.keymap.set("n", "<C-e>", "3<C-e>", opts("Scroll down"))
vim.keymap.set("n", "<C-y>", "3<C-y>", opts("Scroll up"))

--<leader>j keymaps

-- Save file on space
vim.keymap.set("n", "<leader>jw", "<cmd>w<cr>", opts("Save"))
vim.keymap.set("n", "<leader>jj", "<cmd>w<cr>", opts("Save"))

-- Quit file
vim.keymap.set("n", "<leader>jq", "<cmd>q<cr>", opts("Quit"))

-- Save and exit
vim.keymap.set("n", "<leader>jx", "<cmd>x<cr>", opts("Save and exit"))

-- Select all
vim.keymap.set("n", "<leader>jy", "ggVGy", opts("Yank all"))
-- vim.keymap.set("n", "<leader>jy", "ggVGy<C-O>", opts("Yank all"))
vim.keymap.set("n", "<leader>jv", "ggVG<C-O>", opts("Select all"))

-- Case change
vim.keymap.set("n", "<leader>ju", "gUiwe", opts("Change case to UPPERCASE"))
vim.keymap.set("n", "<leader>ji", "guiwe", opts("Change case to lowercase"))
