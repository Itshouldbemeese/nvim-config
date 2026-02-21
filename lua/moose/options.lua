-- Moose's Neovim options.lua file. No tampering!

-- Keep things clean with local variable
local opt = vim.opt

-- Keep cursor width when in insert mode
opt.guicursor = ""

-- Add line numbers to left hand side
opt.number = true
-- Make line numbers relative to cursor
opt.relativenumber = true

-- Tab length
opt.tabstop = 4
opt.softtabstop = 4
opt.shiftwidth = 4
opt.expandtab = true

-- Auto indent
opt.smartindent = true
opt.autoindent = true

-- Directory change on open
opt.autochdir = true

-- Line wrapping
opt.wrap = false

-- Add case insensitivity for search unless specified
opt.ignorecase = true
opt.smartcase = true

-- Search highlighting
opt.hlsearch = false
opt.incsearch = true

-- Keep at least eight lines of padding on the window
opt.scrolloff = 8

-- Add cursor line for better visibility
opt.cursorline = true

-- Update time
opt.updatetime = 50

-- Appearance 
opt.termguicolors = true
opt.background = "dark"
opt.signcolumn = "yes"
opt.colorcolumn = "80"

-- Makes backspace work as expected
opt.backspace = "indent,eol,start"

-- Allow system wide clipboard functionality
opt.clipboard:append("unnamedplus")

-- Changes split window default positions
opt.splitright = true
opt.splitbelow = true

-- Allows Neovim to accept words broken by dashes to be treated as full words
opt.iskeyword:append("-")

