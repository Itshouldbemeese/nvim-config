-- Check if devicons is available
local setup, devicons = pcall(require, "nvim-web-devicons")
if not setup then
	return
end

-- If available, call setup
devicons.setup {
	color_icons = true;
	default = true;
	strict = true;
}
