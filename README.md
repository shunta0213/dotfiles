# My dotfiles

Dotfiles for macOS and Linux.

## Install

See **[INSTALL.md](INSTALL.md)** for the required software and the full setup steps.

```bash
git clone https://github.com/shunta0213/dotfiles.git ~/dotfiles
cd ~/dotfiles
./link.sh -n   # dry run
./link.sh
```

`link.sh` detects the OS and links only the files used on it.
Existing files are moved to `~/.dotfiles_backup/<timestamp>/` before linking.

- Machine-specific shell settings go in `~/.zshrc.local` (not tracked).
- tmux plugins are installed by [tpack](https://github.com/tmuxpack/tpack) and are not tracked.
- To add a new file, add its path to the `COMMON` / `MAC` / `LINUX` list in `link.sh`.

## Platform Specific

|                      | Linux | macOS     |
| -------------------- | ----- | --------- |
| Window Manager       | i3wm  | AeroSpace |
| Terminal Multiplexer | tmux  | tmux      |

| Terminal  | Linux | macOS |
| --------- | ----- | ----- |
| alacritty | ⚪︎  | ⚪︎  |
| iTerm2    | ✖️  | ⚪︎ (config not in repo) |
| wezterm   | ⚪︎  | ⚪︎  |

- Linux only: `.xinitrc`, `.Xmodmap`, i3, polybar, rofi, nitrogen, greenclip
- macOS only: AeroSpace

## Neovim

```
.config/nvim
├── init.lua                 load order: options → keymaps → autocmds → lazy
├── lazy-lock.json           pinned plugin versions (commit after :Lazy sync)
└── lua
    ├── config/              options, keymaps, autocmds, lazy.nvim setup
    └── plugins/
        ├── ui/              colorschemes
        ├── editor/          treesitter, telescope, neo-tree, comment, ...
        ├── coding/          completion, formatter, linter, copilot
        ├── lsp/             lspconfig + mason (servers come from lang/)
        └── lang/            one file per language
```

### Adding a language

Create `lua/plugins/lang/<name>.lua`. Lists and tables are merged with the base specs:

```lua
return {
  -- treesitter parser
  { "nvim-treesitter/nvim-treesitter", opts = { ensure_installed = { "python" } } },
  -- LSP server (installed by mason, enabled automatically)
  { "neovim/nvim-lspconfig", opts = { servers = { pyright = {} } } },
  -- formatter on save
  { "mhartington/formatter.nvim", opts = { filetype = {
    python = { function() return require("formatter.filetypes.python").black() end },
  } } },
  -- linter on save
  { "mfussenegger/nvim-lint", opts = { linters_by_ft = { python = { "ruff" } } } },
}
```
