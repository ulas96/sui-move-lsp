-- Sui Move LSP Plugin for Neovim
-- Provides full LSP support and syntax highlighting for Sui Move smart contracts

--[[
INSTALLATION:
See INSTALLATION.md for complete setup instructions.

QUICK START:
1. Install move-analyzer:
   cargo install --git https://github.com/move-language/move move-analyzer --branch sui-move --features "address32"

2. Configure tree-sitter (see INSTALLATION.md)

3. Add to your Neovim config:
   return {
     dir = "~/Documents/GitHub/sui-move-lsp",
     ft = "move",
     config = function()
       require("sui-move-lsp.lsp").setup()
     end,
   }

FILE ICONS:
The 's' icon for .move files is set up automatically! If you have nvim-web-devicons
installed, Move files will display with the 's' icon in file explorers (nvim-tree, Neo-tree, etc.)
out of the box. See INSTALLATION.md for customization options.

STRUCTURE:
- ftdetect/move.lua      - Filetype detection (auto-loaded)
- plugin/icons.lua       - Icon setup (auto-loaded early by Neovim)
- lua/sui-move-lsp/
  - lsp.lua             - LSP configuration module
  - icons.lua           - Icon setup module
- queries/move/         - Tree-sitter syntax highlighting queries

For complete documentation, see README.md and INSTALLATION.md
--]]

-- NOTE: Icon setup is handled automatically by plugin/icons.lua
-- which is auto-loaded early by Neovim before file explorers initialize
