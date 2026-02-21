-- Check if nvim-cmp is available
local cmp_status, cmp = pcall(require, "cmp")
if not cmp_status then
	return
end

-- If available, call setup
cmp.setup({
	mapping = cmp.mapping.preset.insert({
		["<C-k>"] = cmp.mapping.select_prev_item(),
		["<C-j>"] = cmp.mapping.select_next_item(),
		["<C-b>"] = cmp.mapping.scroll_docs(-4),
		["<C-f>"] = cmp.mapping.scroll_docs(4),
		["<C-Space>"] = cmp.mapping.complete(),
		["<C-e>"] = cmp.mapping.abort(),
		["<CR>"] = cmp.mapping.confirm({ select = false }),
	}),
	sources = cmp.config.sources({
		{ name = "buffer" },
		{ name = "path" },
	}),
})

-- If cmp is available call setup on commandline
cmp.setup.cmdline(":", {
	mapping = cmp.mapping.preset.cmdline(),
	sources = cmp.config.sources({
		{ name = "path" },
		{ name = "cmdline" },
		{ name = "cmdline_history" },
	})
})

-- cmp.setup.cmdline(":!", {
-- 	mapping = cmp.mapping.preset.cmdline(),
-- 	sources = cmp.config.sources({
-- 		{ name = "path" },
-- 		{ name = "cmdline" },
-- 		{ name = "cmdline_history" },
-- 	})
-- })
