-- Filetype detection for Move files
-- This file is automatically loaded by Neovim and registers .move files
vim.filetype.add({
  extension = {
    move = "move",
  },
})

-- Note: Icon registration does NOT belong here when using lazy.nvim with ft = "move"
-- because ftdetect/ only loads after the filetype is detected, which is too late
-- for file explorers. See INSTALLATION.md for proper icon configuration.
