-- List of plugins and files needed at startup
-- Each plugin and it's function can be found in plugins-setup.lua
require("moose.plugins-setup")
require("moose.options")
require("moose.remap")
require("moose.colorscheme")

-- External plugin files
require("moose.plugins.comment")
require("moose.plugins.lualine")
-- require("moose.plugins.nvim-cmp")
require("moose.plugins.autopairs")
require("moose.plugins.autotag")
require("moose.plugins.telescope")
require("moose.plugins.treesitter")
require("moose.plugins.devicons")
-- require("moose.plugins.tree")
require("moose.plugins.gitsigns")

-- Language Server Protocol files
-- require("moose.plugins.lsp.mason")
