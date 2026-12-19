local map = vim.keymap.set

map("t", "<Esc>", "<C-\\><C-n>")
map("n", "<leader>e", vim.cmd.Ex)

map("n", "ss", vim.cmd.split)
map("n", "sj", "<C-w>j")
map("n", "sk", "<C-w>k")
map("n", "sv", vim.cmd.vsplit)
map("n", "sh", "<C-w>h")
map("n", "sl", "<C-w>l")

map("n", "<leader>bd", vim.cmd.bdelete)
map("n", "<leader>bh", vim.cmd.bprev)
map("n", "<leader>bl", vim.cmd.bnext)

map("x", ">", ">gv")
map("x", "<", "<gv")

map("n", "<C-Up>", "<cmd>resize +2<cr>")
map("n", "<C-Down>", "<cmd>resize -2<cr>")
map("n", "<C-Left>", "<cmd>vertical resize -2<cr>")
map("n", "<C-Right>", "<cmd>vertical resize +2<cr>")

map("n", "J", "mzJ`z") -- Remap joining lines
map("n", "<C-d>", "<C-d>zz") -- Keep cursor in place while moving up/down page
map("n", "<C-u>", "<C-u>zz")
map("n", "n", "nzzzv") -- center screen when looping search results
map("n", "N", "Nzzzv")

-- Replace all instances of whatever is under cursor (on line)
map("n", "<leader>r", [[:s/\<<C-r><C-w>\>//gI<Left><Left><Left>]])
