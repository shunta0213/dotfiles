# My dotfiles

Dotfiles for macOS and Linux.

## Docs

| Doc | Contents |
| --- | --- |
| [docs/install.md](docs/install.md) | required software, install commands per OS (macOS / Arch / Ubuntu / headless), first launch |
| [docs/nvim.md](docs/nvim.md) | Neovim layout, plugins, keymaps, adding a language / plugin, troubleshooting |
| [docs/tmux.md](docs/tmux.md) | tmux plugins, keymaps (prefix `Ctrl-a`), fzf shell helpers |

## Quick start

```bash
git clone https://github.com/shunta0213/dotfiles.git ~/dotfiles
cd ~/dotfiles
./link.sh -n   # dry run
./link.sh
```

`link.sh` detects the OS and links only the files used on it.
Existing files are moved to `~/.dotfiles_backup/<timestamp>/` before linking.

- On a machine without a GUI, only the CLI configs are linked (auto-detected, or `./link.sh --headless`).
- Machine-specific shell settings go in `~/.zshrc.local` (not tracked).
- tmux plugins are installed by [tpack](https://github.com/tmuxpack/tpack) and are not tracked.
- To add a new file, add its path to the `COMMON` / `GUI_COMMON` / `MAC_GUI` / `LINUX_GUI` list in `link.sh`.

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

See [docs/nvim.md](docs/nvim.md).
