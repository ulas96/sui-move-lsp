-- Tree-sitter configuration for Sui Move
local M = {}

function M.setup()
  -- Get the plugin directory (sui-move-lsp repo location)
  local plugin_dir = vim.fn.fnamemodify(debug.getinfo(1).source:sub(2), ":h:h:h")
  local queries_src = plugin_dir .. "/queries/move"

  -- Get nvim-treesitter queries directory
  local queries_dest = vim.fn.stdpath("data") .. "/lazy/nvim-treesitter/queries/move"

  -- Create destination directory if it doesn't exist
  vim.fn.mkdir(queries_dest, "p")

  -- Copy query files from repo to nvim-treesitter
  local query_files = { "highlights.scm", "locals.scm", "folds.scm", "indents.scm" }
  for _, file in ipairs(query_files) do
    local src = queries_src .. "/" .. file
    local dest = queries_dest .. "/" .. file

    -- Check if source file exists
    if vim.fn.filereadable(src) == 1 then
      -- Read source file
      local content = vim.fn.readfile(src)
      -- Write to destination
      vim.fn.writefile(content, dest)
      vim.notify("Installed Move query: " .. file, vim.log.levels.INFO)
    end
  end
end

return M
