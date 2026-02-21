-- Check if gitsigns is available
local gitsigns_setup, gitsigns = pcall(require, "gitsigns")
if not gitsigns_setup then
	return
end

-- If available, call setup
gitsigns.setup()
