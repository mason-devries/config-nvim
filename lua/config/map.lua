-- leaders
vim.g.mapleader = ' '
vim.g.maplocalleader = ','

-- visual block shifting
vim.keymap.set('v', "H", '<gv')
vim.keymap.set('v', "J", ":m '>+1<CR>gv=gv")
vim.keymap.set('v', "K", ":m '<-2<CR>gv=gv")
vim.keymap.set('v', "L", ">gv")

-- pane navigation
vim.keymap.set('n', "<C-h>", "<C-w>h")
vim.keymap.set('n', "<C-j>", "<C-w>j")
vim.keymap.set('n', "<C-k>", "<C-w>k")
vim.keymap.set('n', "<C-l>", "<C-w>l")

-- terminal pane navigation
-- vim.keymap.set('t', "<C-h>", "<C-\\><C-N><C-h>")
-- vim.keymap.set('t', "<C-j>", "<C-\\><C-N><C-j>")
-- vim.keymap.set('t', "<C-k>", "<C-\\><C-N><C-k>")
-- vim.keymap.set('t', "<C-l>", "<C-\\><C-N><C-l>")
vim.keymap.set('t', "<C-h>", "<Left>")
vim.keymap.set('t', "<C-j>", "<Down>")
vim.keymap.set('t', "<C-k>", "<Up>")
vim.keymap.set('t', "<C-l>", "<Right>")

-- tab navigation
-- vim.keymap.set('n', "<leader>tp", ":tabp<CR>")
-- vim.keymap.set('n', "<leader>tn", ":tabn<CR>")
-- vim.keymap.set('n', "<leader>te", ":tabe<CR>")
-- vim.keymap.set('n', "<leader>tc", ":tabc<CR>")

-- File navigation with yazi
vim.keymap.set('n', '<leader>y', ':Yazi<cr>')

-- open diagnostic float
vim.keymap.set('n', "<leader>vd", vim.diagnostic.open_float)

-- Escape behavior
vim.keymap.set("t", "<Esc>", [[<C-\><C-n>]])
vim.keymap.set("n", "<Esc>", ":nohlsearch<CR>", { silent = true })
