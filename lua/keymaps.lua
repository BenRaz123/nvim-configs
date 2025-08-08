vim.g.mapleader = " "

vim.keymap.set({"i", "n"}, "<C-c>", "<cmd>noh<cr>")

vim.keymap.set("i", "<S-Tab>", "<C-x><C-o>")

vim.keymap.set("v", ">", ">gv")
vim.keymap.set("v", "<", "<gv")

vim.keymap.set("n", "<leader>c", ":clo<cr>")
vim.keymap.set("n", "<C-a>", "ggVGG")
vim.keymap.set('n', 'e', ':Ex<cr>')
