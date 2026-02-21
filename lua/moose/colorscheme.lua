local status, _ = pcall(vim.cmd, "colorscheme catppuccin")
if not status then
	print("Yo ain't no theme here!")
	return
end
