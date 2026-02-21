-- Remaps the '<leader>' key to 'Spacebar'
vim.g.mapleader = " "
-- Command is 'Spacebar + pv' to boot you back out into Netrw
vim.keymap.set("n", "<leader>pv", vim.cmd.Ex)
