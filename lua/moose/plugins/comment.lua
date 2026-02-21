-- Check if Comment.nvim is available
local setup, comment = pcall(require, "Comment")
if not setup then
	return
end

-- If available, call setup
comment.setup()
