-- LSP configuration for Sui Move
local M = {}

function M.setup()
  -- Check if cmp-nvim-lsp is available for enhanced capabilities
  local cmp_status, cmp_nvim_lsp = pcall(require, "cmp_nvim_lsp")
  local capabilities = vim.lsp.protocol.make_client_capabilities()

  if cmp_status then
    capabilities = cmp_nvim_lsp.default_capabilities(capabilities)
  end

  -- LSP server configuration
  local config = {
    capabilities = capabilities,

    -- Command to start the LSP server
    cmd = { "move-analyzer" },
    -- Optional: Specify full path if move-analyzer is not in PATH
    -- cmd = { vim.fn.expand("~/.cargo/bin/move-analyzer") },

    -- Filetypes to attach to
    filetypes = { "move" },

    -- Root directory markers to identify the project root
    root_markers = { "Move.toml", ".git" },

    -- Server settings (optional customizations)
    settings = {
      move = {
        -- Enable inlay hints for better code understanding
        inlayHints = {
          enable = true,
        },
      },
    },

    -- Handlers for better diagnostics display
    handlers = {
      ["textDocument/publishDiagnostics"] = vim.lsp.with(vim.lsp.diagnostic.on_publish_diagnostics, {
        -- Enable virtual text for inline diagnostics
        virtual_text = true,
        -- Show signs in the gutter
        signs = true,
        -- Update diagnostics in insert mode
        update_in_insert = false,
        -- Underline problematic code
        underline = true,
      }),
    },
  }

  -- Use the modern vim.lsp.config API (Neovim 0.11+)
  -- Falls back to lspconfig for older versions
  if vim.lsp.config then
    -- Modern API (Neovim 0.11+)
    vim.lsp.config("move_analyzer", config)
    vim.lsp.enable("move_analyzer")
  else
    -- Fallback to nvim-lspconfig for Neovim < 0.11
    local status, lspconfig = pcall(require, "lspconfig")
    if not status then
      vim.notify("nvim-lspconfig not found. Please install it or upgrade to Neovim 0.11+.", vim.log.levels.ERROR)
      return
    end

    -- For lspconfig, convert root_markers to root_dir function
    config.root_dir = lspconfig.util.root_pattern("Move.toml", ".git")
    config.root_markers = nil -- Remove root_markers as lspconfig doesn't use it

    lspconfig.move_analyzer.setup(config)
  end

  -- Enable semantic token highlighting if supported
  -- This provides context-aware syntax highlighting beyond tree-sitter
  vim.api.nvim_create_autocmd("LspAttach", {
    group = vim.api.nvim_create_augroup("SuiMoveLspConfig", { clear = true }),
    callback = function(args)
      local client = vim.lsp.get_client_by_id(args.data.client_id)
      if client and client.name == "move_analyzer" then
        -- Enable semantic tokens if the server supports it
        if client.server_capabilities.semanticTokensProvider then
          vim.lsp.semantic_tokens.start(args.buf, client.id)
        end

      end
    end,
  })

  -- Format on save using aptos move fmt
  vim.api.nvim_create_autocmd("BufWritePost", {
    pattern = "*.move",
    group = vim.api.nvim_create_augroup("MoveFormatOnSave", { clear = true }),
    callback = function(ev)
      local bufnr = ev.buf
      local file_path = vim.api.nvim_buf_get_name(bufnr)
      if file_path == "" or vim.fn.filereadable(file_path) ~= 1 then
        return
      end

      vim.fn.system({ "aptos", "move", "fmt", "--file-path", file_path })
      if vim.v.shell_error == 0 then
        vim.schedule(function()
          -- Only reload if buffer still exists and is valid
          if vim.api.nvim_buf_is_valid(bufnr) then
            local view = vim.fn.winsaveview()
            vim.api.nvim_buf_call(bufnr, function()
              vim.cmd("silent! e!")
            end)
            vim.fn.winrestview(view)
          end
        end)
      end
    end,
  })

  -- Note: Icon setup is NOT done here because this function runs too late
  -- (after opening a .move file) for file explorers to display icons.
  -- See INSTALLATION.md for proper icon configuration.
end

return M
