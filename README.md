<div align="center">
  <img src="assets/move-logo.svg" alt="Move Logo" width="100"/>
</div>

# Sui Move LSP for Neovim

A production-ready, **self-contained** Neovim plugin providing full Language Server Protocol (LSP) support and Rust-style syntax highlighting for the Sui Move smart contract language.

## Features

- **Self-Contained Repository**: All configurations, queries, and settings included - just clone and use
- **Full LSP Support**: Autocomplete, diagnostics, hover information, go-to-definition, find references, and more
- **Rust-Style Syntax Highlighting**: Tree-sitter based highlighting that **exactly matches** Rust's color scheme
  - Keywords, types, functions, comments, and `::` all colored identically to Rust
  - Automatic query installation from the repository
- **Semantic Tokens**: Context-aware highlighting from the LSP server
- **Automatic Filetype Detection**: Automatically recognizes `.move` files
- **LazyVim Integration**: Seamless integration with LazyVim and nvim-lspconfig
- **Production Ready**: Used in active development with comprehensive documentation

## Prerequisites

- Neovim >= 0.9.0 (0.11+ recommended for modern LSP API)
- [LazyVim](https://www.lazyvim.org/) or [Lazy.nvim](https://github.com/folke/lazy.nvim)
- [nvim-lspconfig](https://github.com/neovim/nvim-lspconfig) (only needed for Neovim < 0.11)
- [nvim-treesitter](https://github.com/nvim-treesitter/nvim-treesitter)
- Rust toolchain (for installing move-analyzer)

**Note:** Neovim 0.11+ uses the built-in `vim.lsp.config` API and doesn't require nvim-lspconfig. The plugin automatically detects your Neovim version and uses the appropriate API.

## What's Automatic vs Manual Setup

**✅ Handled Automatically by This Plugin:**
- Filetype detection for `.move` files
- LSP client configuration and startup
- File icons ("s" in Sui blue) in file explorers
- Tree-sitter syntax highlighting queries
- Semantic token highlighting
- Modern Neovim 0.11+ API support with backward compatibility

**⚙️ Requires One-Time Manual Setup:**
1. **move-analyzer binary** - Must be installed via cargo (see Step 2 below)
2. **Tree-sitter parser** - Must be added to your treesitter config (see Step 3a below)

**After the one-time setup, everything else is automatic with just:**
```lua
require("sui-move-lsp.lsp").setup()
```

## Quick Start

### 1. Clone This Repository

```bash
# Clone to your preferred location
cd ~/Documents/GitHub/
git clone <your-repo-url> sui-move-lsp
```

**Note:** Adjust the path `~/Documents/GitHub/sui-move-lsp` based on where you clone the repo.

### 2. Install Rust & move-analyzer

```bash
# Install Rust (if not already installed)
curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs | sh
source ~/.zshrc  # or ~/.bashrc

# Install move-analyzer LSP Server
cargo install --git https://github.com/move-language/move move-analyzer --branch sui-move --features "address32"

# Verify installation
move-analyzer --version
# Should output: move-analyzer 1.0.0
```

Ensure `~/.cargo/bin` is in your PATH:
```bash
echo 'export PATH="$HOME/.cargo/bin:$PATH"' >> ~/.zshrc  # or ~/.bashrc
source ~/.zshrc
```

### 3. Configure Tree-sitter Parser

**Edit:** `~/.config/nvim/lua/[your-name]/plugins/treesitter.lua`

```lua
return {
  "nvim-treesitter/nvim-treesitter",
  build = ":TSUpdate",
  config = function()
    local treesitter = require("nvim-treesitter.configs")

    -- Add Move parser configuration (not in official registry)
    local parser_config = require("nvim-treesitter.parsers").get_parser_configs()
    parser_config.move = {
      install_info = {
        url = "https://github.com/tzakian/tree-sitter-move",
        files = { "src/parser.c" },
        branch = "main",
        generate_requires_npm = false,
        requires_generate_from_grammar = false,
      },
      filetype = "move",
    }

    treesitter.setup({
      ensure_installed = {
        -- ... your other parsers ...
        "move",  -- Add this
      },
      -- ... rest of your config ...
    })
  end,
}
```

### 4. Configure the Plugin

**Create:** `~/.config/nvim/lua/[your-name]/plugins/sui-move.lua`

```lua
return {
  -- Point to your local clone of the repository
  dir = "~/Documents/GitHub/sui-move-lsp",

  -- Load when opening .move files
  ft = "move",

  -- Optional: Ensure nvim-web-devicons is loaded for icons
  dependencies = { "nvim-tree/nvim-web-devicons" },

  config = function()
    require("sui-move-lsp.lsp").setup()
  end,
}
```

**Important:** Replace `~/Documents/GitHub/sui-move-lsp` with your actual clone path.

### 5. Restart Neovim

```bash
# Close Neovim completely
:qa!

# Reopen Neovim
nvim
```

The Move parser will auto-install on first launch.

## What Works Automatically

After installation, everything works out of the box:

- ✅ **Filetype detection** - `.move` files recognized automatically
- ✅ **File icons** - 's' icon in Sui blue displays in file explorers (nvim-tree, Neo-tree)
- ✅ **LSP support** - Autocomplete, diagnostics, go-to-definition, etc.
- ✅ **Syntax highlighting** - Rust-style syntax highlighting via tree-sitter
- ✅ **Semantic tokens** - Context-aware highlighting from LSP

**Want to customize the icon?** See the [File Icons](#file-icons) section below.

## Configuration

The plugin works out of the box with sensible defaults. However, you can customize it if needed:

### Custom LSP Settings

Edit `lua/sui-move-lsp/lsp.lua` to customize LSP behavior:

```lua
-- Example: Change binary path if move-analyzer is not in PATH
lspconfig.move_analyzer.setup({
  cmd = { "/custom/path/to/move-analyzer" },
  -- other settings...
})
```

### File Icons

**✅ Icons Work Automatically**

The 's' icon for `.move` files is configured automatically when the plugin loads. If you have [nvim-web-devicons](https://github.com/nvim-tree/nvim-web-devicons) installed, the icon will display in file explorers (nvim-tree, Neo-tree, etc.) without any additional configuration.

**Default Icon:** "s" in Sui brand blue (`#4C75A3`)

The icon setup happens automatically in `init.lua` when the plugin is loaded.

#### Customizing the Icon (Optional)

If you want to use a different icon or color, you can override the automatic setup by calling `icons.setup()` in your plugin config with custom options:

```lua
return {
  dir = "~/Documents/GitHub/sui-move-lsp",
  ft = "move",
  config = function()
    require("sui-move-lsp.lsp").setup()
    -- Override the automatic icon setup with custom options
    require("sui-move-lsp.icons").setup({
      icon = "󰈸",        -- Water droplet (requires Nerd Font)
      color = "#4C75A3",  -- Custom color
    })
  end,
}
```

**Available Icons:**
- `s` - Lowercase "s" (default, works without special fonts)
- `󰈸` - Water droplet (Material Design, requires Nerd Font)
- `󰡰` - Flame (requires Nerd Font)
- `` - Alternative droplet (Font Awesome, requires Nerd Font)

**Note:** Icons other than 's' require a Nerd Font to be installed and configured in your terminal.

##### Install a Nerd Font

**macOS (Homebrew):**
```bash
brew install font-jetbrains-mono-nerd-font
# OR
brew install font-fira-code-nerd-font
```

**Manual Download:**
1. Visit https://www.nerdfonts.com/
2. Download **JetBrainsMono Nerd Font**, **FiraCode Nerd Font**, or **Hack Nerd Font**
3. Install the `.ttf` files

##### Configure Your Terminal

**Ghostty** (`~/.config/ghostty/config`):
```conf
font-family = "JetBrainsMono Nerd Font"
font-size = 13
```

**iTerm2:**
1. Preferences (⌘,) → Profiles → Text
2. Click "Change Font"
3. Select your installed Nerd Font

**Alacritty** (`~/.config/alacritty/alacritty.yml`):
```yaml
font:
  normal:
    family: "JetBrainsMono Nerd Font"
```

**WezTerm** (`~/.wezterm.lua`):
```lua
config.font = wezterm.font("JetBrainsMono Nerd Font")
```

**Kitty** (`~/.config/kitty/kitty.conf`):
```conf
font_family JetBrainsMono Nerd Font
```

After configuring, **completely restart your terminal** and Neovim.

### Integration with Existing LSP Keybindings

The plugin automatically integrates with your existing LSP keybindings from LazyVim. When you open a `.move` file, all your configured LSP shortcuts will work:

- `gd` - Go to definition
- `gr` - Find references
- `K` - Hover documentation
- `<leader>ca` - Code actions
- And more (based on your LazyVim configuration)

## Usage

### Creating a New Move Project

Every Move project requires a specific structure:

```
my_move_project/
├── Move.toml          # Package manifest
└── sources/           # Your .move files go here
    └── example.move
```

**1. Create the directory structure:**
```bash
mkdir -p my_move_project/sources
cd my_move_project
```

**2. Create `Move.toml`:**
```toml
[package]
name = "my_move_project"
version = "0.0.1"

[dependencies]
Sui = { git = "https://github.com/MystenLabs/sui.git", subdir = "crates/sui-framework/packages/sui-framework", rev = "mainnet" }

[addresses]
my_move_project = "0x0"
```

**3. Create your Move files in `sources/`:**
```bash
nvim sources/my_module.move
```

**4. Start coding!** The LSP will automatically attach when you open `.move` files.

### IDE Features

Once set up, you have full IDE support:

- **Autocomplete**: Smart completions as you type
- **Go to Definition**: `gd` on any symbol
- **Find References**: `gr` to find all usages
- **Hover Documentation**: `K` to see type information
- **Diagnostics**: Real-time error checking
- **Code Actions**: `<leader>ca` for quick fixes
- **Rename**: `<leader>rn` to rename symbols
- **Format**: Works with your existing formatters

### Syntax Highlighting

The syntax highlighting is configured to match Rust's color scheme:
- `module` in Move → colored like `mod` in Rust
- `fun` in Move → colored like `fn` in Rust
- `struct`, `public`, types, etc. → same colors as Rust

## Troubleshooting

### LSP Crashes on Startup

**Error**: `Client move_analyzer quit with exit code 101`

**Solution**: Make sure your project has the `sources/` directory:
```bash
mkdir -p sources
# Move your .move files into sources/
mv *.move sources/
```

The LSP requires the standard Move project structure with `Move.toml` in the root and `.move` files in `sources/`.

### LSP Not Starting

1. **Verify move-analyzer is installed**:
   ```bash
   which move-analyzer
   # Should output: /Users/[your-name]/.cargo/bin/move-analyzer

   move-analyzer --version
   # Should output: move-analyzer 1.0.0
   ```

2. **Check LSP status in Neovim**:
   ```vim
   :LspInfo
   ```
   Should show `move_analyzer` as attached.

3. **Check LSP logs for errors**:
   ```vim
   :LspLog
   ```

4. **Verify project structure**:
   ```bash
   # Your project should have:
   ls -la
   # Move.toml
   # sources/
   ```

### No Syntax Highlighting (Gray Text)

**Problem**: Code appears in plain gray without colors.

**Solutions**:

1. **Verify Move parser is installed**:
   ```vim
   :lua print(require('nvim-treesitter.parsers').has_parser('move'))
   ```
   Should output: `true`

2. **Check if highlight queries exist**:
   ```bash
   ls ~/.local/share/nvim/lazy/nvim-treesitter/queries/move/
   # Should show: highlights.scm, locals.scm
   ```

3. **If queries are missing**, reinstall them:
   ```bash
   mkdir -p ~/.local/share/nvim/lazy/nvim-treesitter/queries/move
   curl -o ~/.local/share/nvim/lazy/nvim-treesitter/queries/move/highlights.scm \
     https://raw.githubusercontent.com/tzakian/tree-sitter-move/main/queries/highlights.scm
   ```

4. **Manually enable tree-sitter** (if auto-start fails):
   ```vim
   :lua vim.treesitter.start()
   ```

### Parser Installation Errors

**Error**: `Error during tarball extraction` or `Unrecognized archive format`

**Solution**: This is already fixed in the tree-sitter config. If you still see this, make sure your tree-sitter config includes the parser configuration from Step 3a.

**Error**: `Parser not available for language "move"`

**Solution**: Add the parser configuration to your `treesitter.lua` as shown in Step 3a of the installation guide.

### move-analyzer Not in PATH

If you get "command not found" errors:

```bash
# Add to ~/.zshrc or ~/.bashrc:
export PATH="$HOME/.cargo/bin:$PATH"

# Then reload:
source ~/.zshrc
```

### Common Issues Checklist

If things aren't working, verify:

- [ ] `move-analyzer` is installed and in PATH
- [ ] Project has `Move.toml` in root
- [ ] `.move` files are in `sources/` directory
- [ ] Tree-sitter Move parser is installed
- [ ] Highlight queries exist in `~/.local/share/nvim/lazy/nvim-treesitter/queries/move/`
- [ ] Plugin is in your Neovim config
- [ ] You've restarted Neovim after configuration changes

## LSP Features

Once set up, you'll have access to:

- **Autocompletion**: Intelligent code completion for Move types, functions, and modules
- **Diagnostics**: Real-time error and warning detection
- **Hover Information**: Type information and documentation on hover
- **Go to Definition**: Jump to symbol definitions
- **Find References**: Find all references to a symbol
- **Inlay Hints**: Inline type hints for better code understanding
- **Code Actions**: Quick fixes and refactoring suggestions
- **Semantic Highlighting**: Context-aware syntax highlighting

## Resources

- [Sui Move Documentation](https://docs.sui.io/concepts/sui-move-concepts)
- [Move Language Reference](https://docs.sui.io/references/move)
- [move-analyzer Documentation](https://docs.sui.io/references/ide/move)
- [nvim-lspconfig](https://github.com/neovim/nvim-lspconfig)
- [tree-sitter-move](https://github.com/tree-sitter-grammars/tree-sitter-move)

## Changelog

### v0.2.0 - Enhanced Rust-Style Syntax Highlighting (2025-01-22)

**Major Improvements:**
- **Perfect Rust Alignment**: Syntax highlighting now matches Rust's tree-sitter patterns exactly
- **Enhanced Punctuation**: Proper distinction between `@punctuation.bracket` (for `()`, `[]`, `{}`, `<`, `>`) and `@punctuation.delimiter` (for `::`, `,`, `.`, `;`)
- **Generic Type Brackets**: Added specific highlighting for `<` and `>` in type parameter contexts
- **Improved Function Calls**: Enhanced patterns for scoped function calls (e.g., `module::function()`)
- **Comprehensive Operators**: Explicit highlighting for all operators (`+`, `-`, `*`, `/`, `%`, `==`, `!=`, `<`, `>`, `<=`, `>=`, `&&`, `||`, `!`, etc.)
- **Additional Capture Groups**: Added `@string.escape` for escape sequences and `@character.special` for special characters
- **Better Module Paths**: Improved scoped identifier highlighting for module and type paths
- **Complete locals.scm**: Fully implemented variable scoping patterns for better semantic analysis

**New Query Files:**
- `queries/move/folds.scm` - Intelligent code folding
- `queries/move/indents.scm` - Automatic indentation (Rust-style)

**Benefits:**
- Visual consistency with Rust code for developers familiar with Rust syntax
- Better code readability with more precise syntax highlighting
- Improved LSP integration with complete scoping rules
- Enhanced editing experience with code folding and smart indentation
- Works seamlessly with Tokyonight, Catppuccin, Gruvbox, and other popular themes

## Contributing

Contributions are welcome! If you encounter issues or have suggestions:

1. Check existing issues
2. Create a new issue with details about your setup
3. Submit a pull request with improvements

## License

This plugin follows the licensing of its dependencies. The Move language and move-analyzer are maintained by Mysten Labs.

## Acknowledgments

- Mysten Labs for the Sui blockchain and move-analyzer
- The Move language community
- nvim-lspconfig and nvim-treesitter maintainers