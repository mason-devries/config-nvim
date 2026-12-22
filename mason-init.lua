require("config.lazy")

-- Line numbers
vim.opt.number = true

-- Search
vim.opt.hlsearch = true      -- Highlight search matches
vim.opt.incsearch = true     -- Show matches while typing
vim.opt.ignorecase = true    -- Case-insensitive by default
vim.opt.smartcase = true     -- Unless uppercase used

-- Tabs and indentation
vim.opt.tabstop = 4
vim.opt.shiftwidth = 4
vim.opt.expandtab = true
vim.opt.smartindent = true

-- UI
vim.opt.termguicolors = true
vim.opt.cursorline = true
vim.opt.signcolumn = "yes"

-- Scrolling
vim.opt.scrolloff = 8

-- Mouse support
vim.opt.mouse = "a"

-- System clipboard
vim.opt.clipboard = "unnamedplus"

-- Split behavior
vim.opt.splitbelow = true
vim.opt.splitright = true

-- Better update timing
vim.opt.updatetime = 250

-- Show invisible characters
vim.opt.list = true
vim.opt.listchars = {
    tab = "▸ ",
    trail = "·",
    extends = "→",
    precedes = "←",
}

-- Leader key
vim.g.mapleader = " "

--
-- KEYMAPS
--

local map = vim.keymap.set

-- Clear search highlights with Esc
map("n", "<Esc>", ":nohlsearch<CR>", { silent = true })

-- Quick save
map("n", "<leader>w", ":w<CR>", { silent = true })

-- Quick quit
map("n", "<leader>q", ":q<CR>", { silent = true })

-- Terminal binds
map("t", "<Esc>", [[<C-\><C-n>]])

-- Window navigation
map("n", "<leader>wh", "<C-w>h")
map("n", "<leader>wj", "<C-w>j")
map("n", "<leader>wk", "<C-w>k")
map("n", "<leader>wl", "<C-w>l")

-- Tab management
map("n", "<leader>te", "<cmd>tabnew<CR>", { desc = "New tab" })
map("n", "<leader>tq", "<cmd>tabclose<CR>", { desc = "Close tab" })

-- Navigate tabs
map("n", "<leader>th", "<cmd>tabprevious<CR>", { desc = "Previous tab" })
map("n", "<leader>tl", "<cmd>tabnext<CR>", { desc = "Next tab" })

-- Alternative vim-style names
map("n", "<leader>tp", "<cmd>tabprevious<CR>", { desc = "Previous tab" })
map("n", "<leader>tn", "<cmd>tabnext<CR>", { desc = "Next tab" })

-- Jump to tab #
for i = 1, 9 do
    map("n", "<leader>t" .. i,
        "<cmd>tabnext " .. i .. "<CR>",
        { desc = "Tab " .. i })
end

-- Move current tab
map("n", "<leader>t<", "<cmd>tabmove -1<CR>", { desc = "Move tab left" })
map("n", "<leader>t>", "<cmd>tabmove +1<CR>", { desc = "Move tab right" })

-- Page Binds
map("n", "<leader>j", "<C-d>", { desc = "Page Down"})
map("n", "<leader>k", "<C-u>", { desc = "Page Up"})
