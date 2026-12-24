# My dotfiles

## Install

Works on macOS and Linux. `link.sh` detects the OS and links only the files used on it.
Existing files are moved to `~/.dotfiles_backup/<timestamp>/` before linking.

```bash
cd
git clone https://github.com/shunta0213/dotfiles.git
cd dotfiles
./link.sh -n   # dry run
./link.sh
```

- Machine-specific shell settings go in `~/.zshrc.local` (not tracked).
- tmux plugins are installed by [tpack](https://github.com/tmuxpack/tpack) and are not tracked.
- To add a new file, add its path to the `COMMON` / `MAC` / `LINUX` list in `link.sh`.

### Platform Specific

The config files for following application are included:

- Common applications

|                      | Linux | MacOS        |
| -------------------- | ----- | ------------ |
| Window Manager       | i3wm  | yabai / skhd |
| Terminal Multiplexer | tmux  | tmux         |


- Terminal Emulators

| Terminal  | Linux | MacOS |
| --------- | ----- | ----- |
| alacritty | ⚪︎  | ⚪︎  |
| iTerm2    | ✖️  | ⚪︎ (config not in repo) |
| wezterm   | ⚪︎  | ⚪︎  |

- Linux only: `.xinitrc`, `.Xmodmap`, i3, polybar, rofi, nitrogen, greenclip
- macOS only: yabai, skhd
