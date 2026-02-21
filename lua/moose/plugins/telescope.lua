local builtin = require('telescope.builtin')
-- Custom keybind to search entirety of current working directory
-- Keybind is set to 'Spacebar + pf'
vim.keymap.set('n', '<leader>pf', builtin.find_files, {})
vim.keymap.set('n', '<C-p>', builtin.git_files, {})
