-- Installs plugin manager Packer if it isn't already
-- REPO: wbthomason/packer.nvim
local ensure_packer = function()
  local fn = vim.fn
  local install_path = fn.stdpath('data')..'/site/pack/packer/start/packer.nvim'
  if fn.empty(fn.glob(install_path)) > 0 then
    fn.system({'git', 'clone', '--depth', '1', 'https://github.com/wbthomason/packer.nvim', install_path})
    vim.cmd [[packadd packer.nvim]]
    return true
  end
  return false
end

local packer_bootstrap = ensure_packer()

-- Installs or removes plugins from list whenever plugins-setup.lua is written to
vim.cmd([[
  augroup packer_user_config
    autocmd!
    autocmd BufWritePost plugins-setup.lua source <afile> | PackerSync
  augroup end
]])

-- Load Packer with an error handler if unavailable
local status, packer = pcall(require, "packer")
if not status then
	return
end

-- List of plugins enabled
return packer.startup(function(use)
	-- Packer itself
	use("wbthomason/packer.nvim")
	-- Lua dependency
	use("nvim-lua/plenary.nvim")
	-- Preferred color scheme
	use("catppuccin/nvim")
	-- Bindings for surround text function
	use("tpope/vim-surround")
	-- Bindings for fast commenting
	use("numToStr/Comment.nvim")
	-- Status bar with icons
	use {
		"nvim-lualine/lualine.nvim",
		requires = { "nvim-tree/nvim-web-devicons", opt = true }
	}
	-- Autocomplete
	-- use("hrsh7th/nvim-cmp")
	-- Source for autocomplete to recommend text from file
	-- use("hrsh7th/cmp-buffer")
	-- Source for autocomplete to recommend file paths
	-- use("hrsh7th/cmp-path")
	-- Autocomplete for command mode
	-- use("hrsh7th/cmp-cmdline")
	-- use("dmitmel/cmp-cmdline-history")
	-- LSP server manager
	-- use("williamboman/mason.nvim")
	-- use("williamboman/mason-lspconfig.nvim")
	-- LSP sever configurer
	-- use("neovim/nvim-lspconfig")
	-- Better syntax highlighting
	use({
		"nvim-treesitter/nvim-treesitter",
		run = function()
			require("nvim-treesitter.install").update({ with_sync = true})
		end,
	})
	-- Autoclose symbol pairs
	use("windwp/nvim-autopairs")
	-- Tag autocloser
	use("windwp/nvim-ts-autotag")

	-- Git GUI integration
	use("lewis6991/gitsigns.nvim")

	-- File explorer
    -- use("nvim-tree/nvim-tree.lua")

	-- Icons for file explorer
	use("nvim-tree/nvim-web-devicons")

    -- Fuzzy finder
    use {'nvim-telescope/telescope.nvim'}

	if packer_bootstrap then
		require("packer").sync()
	end
end)
