-- Check if nvim-tree.lua is available
local setup, tree = pcall(require, "nvim-tree")
if not setup then
	return
end

-- If available, call setup
tree.setup()
