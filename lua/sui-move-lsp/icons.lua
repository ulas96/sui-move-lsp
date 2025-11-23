-- Icon configuration for Move files using nvim-web-devicons
-- This module provides optional icon setup for .move files
local M = {}

-- Default icon configuration
-- Users can override these by passing options to setup()
local default_config = {
	icon = "s", -- Water droplet (Material Design) - widely supported
	color = "#4C75A3", -- Sui brand blue
	cterm_color = "67",
	name = "Move",
}

-- Setup function to register the Move icon with nvim-web-devicons
-- @param opts table Optional configuration to override defaults
--              opts.icon: string - The icon character to use
--              opts.color: string - Hex color code
--              opts.cterm_color: string - Terminal color code
--              opts.name: string - Icon name
function M.setup(opts)
	opts = opts or {}

	-- Merge user options with defaults
	local config = vim.tbl_deep_extend("force", default_config, opts)

	local has_devicons, devicons = pcall(require, "nvim-web-devicons")

	if not has_devicons then
		vim.notify(
			"nvim-web-devicons not found. Install it to see Move file icons in file explorers.",
			vim.log.levels.WARN
		)
		return
	end

	-- Register the Move icon using set_icon which works after devicons initialization
	-- This is more reliable than setup() when devicons is already loaded
	devicons.set_icon({
		move = {
			icon = config.icon,
			color = config.color,
			cterm_color = config.cterm_color,
			name = config.name,
		},
	})

	-- Manually create the highlight group with the correct color
	-- This ensures the color is applied even if devicons doesn't do it automatically
	vim.api.nvim_set_hl(0, "DevIconMove", {
		fg = config.color,
		ctermfg = tonumber(config.cterm_color),
	})

	-- Force a refresh by calling get_icon to trigger highlight creation
	devicons.get_icon("test.move", "move")
end

-- Get the current icon configuration
function M.get_config()
	return default_config
end

return M
