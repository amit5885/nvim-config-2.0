local keymap = vim.keymap.set
local opts = { noremap = true, silent = true }

-- Set leader keys
keymap("n", "<Space>", "", opts)
vim.g.mapleader = " "
vim.g.maplocalleader = " "

-- Use jk to exit insert mode
keymap("i", "jk", "<ESC>", { desc = "Exit insert mode with jk" })
keymap("v", "<leader>q", "<ESC>", { desc = "Exit visual mode with q" })

-- Move selected line / block of text in visual mode
keymap("v", "J", ":m '>+1<CR>gv=gv")
keymap("v", "K", ":m '<-2<CR>gv=gv")

-- Center view
keymap("n", "<C-d>", "<C-d>zz")
keymap("n", "<C-u>", "<C-u>zz")

-- Paste from clipboard
keymap("x", "<leader>p", '"_dP')

-- Yank to clipboard
keymap("n", "<leader>y", '"+y')
keymap("v", "<leader>y", '"+y')
keymap("n", "<leader>Y", '"+Y')

-- Clear search highlights
keymap("n", "<leader>nh", ":nohl<CR>", { desc = "Clear search highlights" })

-- Increment/decrement numbers
keymap("n", "<leader>+", "<C-a>", { desc = "Increment number" })
keymap("n", "<leader>-", "<C-x>", { desc = "Decrement number" })

-- Buffer navigation
keymap("n", "<leader>bn", "<Cmd>bnext<CR>", { desc = "Next buffer" })
keymap("n", "<leader>bp", "<Cmd>bprevious<CR>", { desc = "Previous buffer" })

-- Window management
keymap("n", "<leader>sv", "<C-w>v", { desc = "Split window vertically" })
keymap("n", "<leader>sh", "<C-w>s", { desc = "Split window horizontally" })
keymap("n", "<leader>se", "<C-w>=", { desc = "Make splits equal size" })
keymap("n", "<leader>sx", "<cmd>close<CR>", { desc = "Close current split" })

-- Tab management
keymap("n", "<leader>to", "<cmd>tabnew<CR>", { desc = "Open new tab" })
keymap("n", "<leader>tx", "<cmd>tabclose<CR>", { desc = "Close current tab" })
keymap("n", "<leader>tn", "<cmd>tabn<CR>", { desc = "Go to next tab" })
keymap("n", "<leader>tp", "<cmd>tabp<CR>", { desc = "Go to previous tab" })
keymap("n", "<leader>tf", "<cmd>tabnew %<CR>", { desc = "Open current buffer in new tab" })

-- Folding keymaps
keymap("n", "<leader>za", "za", { desc = "Toggle fold" })
keymap("n", "<leader>zo", "zo", { desc = "Open fold" })
keymap("n", "<leader>zc", "zc", { desc = "Close fold" })
keymap("n", "<leader>zO", "zR", { desc = "Open all folds" })
keymap("n", "<leader>zC", "zM", { desc = "Close all folds" })

-- File Explorer (NvimTree)
-- keymap("n", "<leader>ee", "<Cmd>NvimTreeToggle<CR>", { desc = "Toggle File Explorer" })
-- keymap("n", "<leader>m", "<Cmd>NvimTreeFocus<CR>", { desc = "Focus on File Explorer" })
-- keymap("n", "<leader>ec", "<cmd>NvimTreeCollapse<CR>", { desc = "Collapse file explorer" })
-- keymap("n", "<leader>er", "<cmd>NvimTreeRefresh<CR>", { desc = "Refresh file explorer" })
