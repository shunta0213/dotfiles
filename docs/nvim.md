# Neovim config

[← README](../README.md) · [Install](install.md) · [tmux](tmux.md)

Config lives in [`.config/nvim`](../.config/nvim).

Plugin manager: [lazy.nvim](https://github.com/folke/lazy.nvim). Requires Neovim **0.11+** (tested on 0.13).

## Requirements

| Software | Why |
| --- | --- |
| git, curl, unzip | lazy.nvim / mason.nvim downloads |
| C compiler, make | nvim-treesitter parsers, LuaSnip (`jsregexp`) |
| ripgrep | Telescope `live_grep` |
| fd (optional) | faster Telescope `find_files` |
| Node.js 20+ | copilot.vim, jsonls (via mason), markdown-preview |
| Nerd Font | icons (neo-tree, devicons) |
| go | `gofmt` for format on save (stylua / prettier are installed by mason automatically) |
| xclip or wl-clipboard (Linux) | `clipboard=unnamedplus` (falls back to OSC 52 over SSH) |
| ImageMagick, Ghostscript, poppler | pdfreader.nvim (image mode needs a Kitty-graphics terminal, e.g. iTerm2 3.7+) |

Install commands for each OS are in [install.md](install.md).

## Layout

```
.config/nvim
├── init.lua               load order: options → keymaps → autocmds → lazy
├── lazy-lock.json         pinned plugin versions
└── lua
    ├── config/
    │   ├── options.lua    vim options, <leader> (= Space)
    │   ├── keymaps.lua    general keymaps (plugin keymaps live in each spec)
    │   ├── autocmds.lua
    │   └── lazy.lua       lazy.nvim bootstrap + setup
    └── plugins/
        ├── ui/            colorschemes
        ├── editor/        editing / navigation
        ├── coding/        completion, formatter, linter, AI
        ├── lsp/           lspconfig + mason (servers come from lang/)
        └── lang/          one file per language
```

Every file under `plugins/` returns a lazy.nvim spec and is picked up automatically.
Plugins are lazy-loaded by default (`defaults.lazy = true`): give each spec an
`event`, `cmd`, `keys` or `ft`, or set `lazy = false`.

## Plugins

| Directory | Plugin | Purpose |
| --- | --- | --- |
| ui | tokyonight.nvim | colorscheme (moon, transparent) |
| ui | vim-moonfly-colors | alternative colorscheme (disabled) |
| ui | lualine.nvim | status line (mode, git branch, diagnostics, ...) |
| ui | which-key.nvim | popup with the next possible keys after `<leader>` etc. |
| ui | snacks.nvim | nicer `vim.ui.input` / `vim.ui.select`; image rendering for pdfreader |
| editor | nvim-treesitter | syntax highlight / indent |
| editor | telescope.nvim | fuzzy finder |
| editor | neo-tree.nvim | file explorer |
| editor | gitsigns.nvim | git changes in the sign column, hunk preview / stage / blame |
| editor | nvim-autopairs | bracket pairs |
| editor | markdown-preview.nvim | `:MarkdownPreview` in the browser |
| editor | pdfreader.nvim | open PDFs in nvim |
| coding | nvim-cmp + LuaSnip | completion / snippets |
| coding | copilot.vim | GitHub Copilot |
| coding | conform.nvim | format on save |
| coding | nvim-lint | lint on save |
| lsp | nvim-lspconfig, mason.nvim, mason-lspconfig | LSP servers |
| lsp | mason-tool-installer.nvim | installs formatters / linters (stylua, prettier, ...) with mason |
| lang | lazydev.nvim | Neovim Lua API completion (lua) |
| lang | flutter-tools.nvim | Flutter / Dart |
| lang | rustaceanvim | Rust |

### Languages

| File | Treesitter | LSP | Formatter |
| --- | --- | --- | --- |
| `lang/lua.lua` | lua, luadoc | lua_ls | stylua (mason) |
| `lang/web.lua` | javascript, typescript, tsx, json, prisma | jsonls | prettier (mason) |
| `lang/go.lua` | go | – | gofmt |
| `lang/python.lua` | python | – | – |
| `lang/dart.lua` | dart | flutter-tools | – |
| `lang/rust.lua` | rust | rustaceanvim | – |

Base parsers (always installed): bash, vim, vimdoc, regex, yaml, markdown, markdown_inline.
Trailing whitespace is removed on save in every filetype.

## Keymaps

`<leader>` is **Space**.

| Key | Mode | Action |
| --- | --- | --- |
| `<leader><leader>`, `<leader>ff` | n | find files |
| `<leader>fg` | n | live grep |
| `<leader>fe` | n | toggle file explorer (git root) |
| `<leader>fo` | n / v | format (also runs on save) |
| `<leader>l` | n | Lazy (plugins) |
| `<leader>cm` | n | Mason (LSP servers / tools) |
| `<leader>?` | n | keymaps of the current buffer (which-key) |
| `tt` | n | open a terminal below |
| `<Esc>` | t | leave terminal mode |
| `gcc` / `gc{motion}` | n / v | toggle comment (built into Neovim) |

LSP (only in buffers with a server attached):

| Key | Action |
| --- | --- |
| `gd` / `gD` | definition / declaration |
| `gr` | references |
| `gi` | implementation |
| `K` | hover |
| `<leader>rn` | rename |
| `<leader>ca` | code action |

Git (in files tracked by git):

| Key | Action |
| --- | --- |
| `]h` / `[h` | next / previous hunk |
| `<leader>gp` | preview hunk |
| `<leader>gs` | stage / unstage hunk (works on a visual selection too) |
| `<leader>gr` | reset hunk |
| `<leader>gb` | blame line |
| `<leader>gd` | diff the file |

Press `<leader>` and wait to see every `<leader>` key (which-key).

Completion (insert mode): `<C-n>` / `<C-p>` select, `<CR>` confirm.
Copilot: `<Tab>` accepts a suggestion.

## How to

### Add a language

Create `lua/plugins/lang/<name>.lua`. Its `opts` are merged into the base specs
(`ensure_installed` lists are appended, tables are deep-merged):

```lua
return {
  -- treesitter parser
  { "nvim-treesitter/nvim-treesitter", opts = { ensure_installed = { "python" } } },
  -- LSP server: installed by mason, enabled automatically
  { "neovim/nvim-lspconfig", opts = { servers = { pyright = {} } } },
  -- formatter on save (names: https://github.com/stevearc/conform.nvim#formatters)
  { "stevearc/conform.nvim", opts = { formatters_by_ft = { python = { "ruff_format" } } } },
  -- install the formatter / linter binaries with mason
  { "WhoIsSethDaniel/mason-tool-installer.nvim", opts = { ensure_installed = { "ruff" } } },
  -- linter on save
  { "mfussenegger/nvim-lint", opts = { linters_by_ft = { python = { "ruff" } } } },
}
```

LSP server names are the ones in
[nvim-lspconfig](https://github.com/neovim/nvim-lspconfig/blob/master/doc/configs.md).

### Add a plugin

Create a file in the matching `plugins/<dir>/`:

```lua
return {
  "author/plugin.nvim",
  event = "VeryLazy",        -- or cmd / keys / ft
  keys = { { "<leader>xx", "<cmd>PluginCmd<cr>", desc = "..." } },
  opts = {},                  -- passed to require("plugin").setup()
}
```

### Update plugins

```vim
:Lazy sync
```

Then commit `lazy-lock.json`. On other machines `:Lazy restore` installs the same versions.
`:Lazy clean` removes plugins that are no longer in the config.

## Troubleshooting

| Problem | Check |
| --- | --- |
| something is broken | `:checkhealth` |
| plugin not loaded / errors | `:Lazy` (press `L` for the log) |
| LSP not attaching | `:checkhealth vim.lsp`, `:Mason` |
| no syntax highlight | `:TSInstall <lang>`, `:checkhealth nvim-treesitter` |
| format on save does nothing | `:ConformInfo` (is the formatter installed? check `:Mason`) |
| messages disappeared | `:messages` |
