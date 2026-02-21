-- Check if autotag is available
local autotag_setup, autotag = pcall(require, "nvim-ts-autotag")
if not autotag_setup then
	return
end

-- If available, call setup
autotag.setup()
