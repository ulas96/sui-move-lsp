-- Auto-loaded icon setup for Move files
-- This file is automatically sourced by Neovim early in the startup process
-- ensuring icons are registered before file explorers display files

-- Only run once
if vim.g.sui_move_icons_loaded then
	return
end
vim.g.sui_move_icons_loaded = 1

-- Set up Move file icons automatically
require("sui-move-lsp.icons").setup()
