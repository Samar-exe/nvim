--==================================================================================================================
-- TITLE: Keymaps
-- DESC: Keymaps for ease of use
--==================================================================================================================
local map = vim.keymap.set

-- [ Center screen when jumping ]
map("n", "n", "nzzzv", { desc = "Next search result (centered)" })
map("n", "N", "Nzzzv", { desc = "Prev search result (centered)" })
map("n", "<C-d>", "<C-d>zz", { desc = "Half page down (centered)" })
map("n", "<C-u>", "<C-u>zz", { desc = "Half page up (centered)" })

-- [ Buffer Navigation ]
map("n", "<leader>bn", "<Cmd>bnext<CR>", { desc = "Next buffer" })
map("n", "<leader>bp", "<Cmd>bprev<CR>", { desc = "Previous buffer" })

-- [ Better Window Navigation ]
map("n", "<C-h>", "<C-w>h", { desc = "Move to left window" })
map("n", "<C-j>", "<C-w>j", { desc = "Move to bottom window" })
map("n", "<C-k>", "<C-w>k", { desc = "Move to top window" })
map("n", "<C-l>", "<C-w>l", { desc = "Move to right window" })

-- [ Splitting & Resizing ]
map("n", "<leader>sv", "<Cmd>vsplit<CR>", { desc = "Split window vertically" })
map("n", "<leader>sh", "<Cmd>split<CR>", { desc = "Split window horizontally" })
map("n", "<C-Up>", "<Cmd>resize +2<CR>", { desc = "Increase window height" })
map("n", "<C-Down>", "<Cmd>resize -2<CR>", { desc = "Decrease window height" })
map("n", "<C-Left>", "<Cmd>vertical resize -2<CR>", { desc = "Decrease window width" })
map("n", "<C-Right>", "<Cmd>vertical resize +2<CR>", { desc = "Increase window height" })

-- [ Better indenting in visual mode ]
map("v", "<", "<gv", { desc = "Indent left and reselect" })
map("v", ">", ">gv", { desc = "Indent right and reselect" })

-- [ Better J behaviour ]
map("n", "J", "mzJ`z", { desc = "Join lines and keep cursor position" })

-- [ Quick config editing ]
map("n", "<leader>rc", "<Cmd>e ~/.config/nvim/init.lua<CR>", { desc = "Edit config" })

-- [ File Explorer ]
map("n", "<leader>e", "<Cmd>NvimTreeFocus<CR>", { desc = "Focus on File Explorer" })
map("n", "\\", "<Cmd>NvimTreeToggle<CR>", { desc = "Toggle File Explorer" })

