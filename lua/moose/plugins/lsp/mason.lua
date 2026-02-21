-- Check if mason itself is available
local mason_status, mason = pcall(require, "mason")
if not mason_status then
	return
end

-- Check if mason_lspconfig is available
local mason_lspconfig_status, mason_lspconfig = pcall(require, "mason-lspconfig")
if not mason_lspconfig_status then
	return
end

-- If mason is available call startup
mason.setup()

-- If mason_lspconfig is available call startup
mason_lspconfig.setup({
	ensure_installed = {
		"pyright",
		"rust-analyzer",
	}
})
