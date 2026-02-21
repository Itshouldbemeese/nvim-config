-- Check if treesitter is available
local treesitter_status, treesitter = pcall(require, "nvim-treesitter.configs")
if not treesitter_status then
	return
end

-- If treesitter is available call setup
treesitter.setup({
	highlight = {
		enable = true
	},
	indent = {
		enable = true
	},
	ensure_installed = {
		"rust",
		"python",
		"markdown",
		"html",
		"css",
		"gitignore",
		"vim",
		"lua",
	},
	auto_install = true
})
