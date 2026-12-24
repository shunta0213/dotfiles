# tmux config

[← README](../README.md) · [Install](install.md) · [Neovim](nvim.md)

Config lives in [`.config/tmux/tmux.conf`](../.config/tmux/tmux.conf)
(tmux reads `~/.config/tmux/tmux.conf` automatically, tmux 3.1+).

## Requirements

| Software | Why |
| --- | --- |
| tmux 3.2+ | popups (tmux-fzf, tpack TUI) |
| [tpack](https://github.com/tmuxpack/tpack) | plugin manager (TPM compatible) |
| fzf | tmux-fzf, shell helpers below |
| pbcopy (macOS) / wl-copy or xclip (Linux) | copy to the system clipboard |
| Nerd Font | tokyo-night status bar icons |

Install commands are in [install.md](install.md).

## Plugins

Installed by tpack into `~/.config/tmux/plugins/` (not tracked by git).

| Plugin | Purpose |
| --- | --- |
| [tmuxpack/tpack](https://github.com/tmuxpack/tpack) | plugin manager |
| [tmux-plugins/tmux-sensible](https://github.com/tmux-plugins/tmux-sensible) | sane defaults + a few keys (`a`, `C-n`, `C-p`, `R`) |
| [sainnhe/tmux-fzf](https://github.com/sainnhe/tmux-fzf) | fzf menu for sessions / windows / panes / commands (`prefix s`) |
| [janoamaral/tokyo-night-tmux](https://github.com/janoamaral/tokyo-night-tmux) | theme + status bar (night, transparent, net speed + IP) |

The network interface for the net speed widget is auto-detected (en0 on macOS, wlan0 / eth0 on Linux).

## Keymaps

The prefix is **`Ctrl-a`** (instead of `Ctrl-b`). `prefix x` below means `Ctrl-a` then `x`.
Keys marked *repeat* can be pressed again without the prefix for a short time.

### Panes

| Key | Action |
| --- | --- |
| `prefix \|` | split left / right |
| `prefix -` | split top / bottom |
| `prefix h` `j` `k` `l` | move to the pane on the left / below / above / right |
| `prefix H` `J` `K` `L` | resize by 5 cells (repeat) |
| `prefix z` | zoom the pane |
| `prefix x` | close the pane |
| `prefix m` | toggle synchronize-panes (type in all panes at once) |

### Windows

| Key | Action |
| --- | --- |
| `prefix c` | new window in the current directory |
| `prefix C-h` / `prefix C-l` | previous / next window (repeat) |
| `prefix C-p` / `prefix C-n` | previous / next window (tmux-sensible) |
| `prefix a` | last window (tmux-sensible) |
| `prefix 0`–`9` | go to window N (numbers start at 0) |
| `prefix ,` | rename the window |

### Sessions

| Key | Action |
| --- | --- |
| `prefix s` | tmux-fzf menu (session / window / pane / command / keybinding ...) |
| `prefix d` | detach |
| `prefix $` | rename the session |

### Copy mode (vi keys)

| Key | Action |
| --- | --- |
| `prefix [` | enter copy mode (or scroll with the mouse) |
| `Space` | start selection |
| `v` / `C-v` | toggle rectangle selection |
| `y` / `Enter` | copy to the system clipboard and exit |
| `prefix ]` | paste |

Mouse is enabled: click to select a pane, drag borders to resize, scroll to enter copy mode.

### Config / plugins

| Key | Action |
| --- | --- |
| `prefix r` | reload `tmux.conf` |
| `prefix I` | install plugins (tpack) |
| `prefix U` | update plugins |
| `prefix M-u` | remove plugins that are no longer listed |
| `prefix T` | tpack TUI (browse / manage plugins) |
| `prefix ?` | list all key bindings |

## Shell helpers

Defined in [`.fzf.zsh`](../.fzf.zsh) (zsh only):

| Command | Action |
| --- | --- |
| `tm` | pick a session with fzf and attach / switch to it |
| `tm <name>` | attach to session `<name>`, creating it if needed |
| `fs [query]` | switch to a session picked with fzf (inside tmux) |
| `ftpane` | jump to any pane in the session with fzf |
| `tmuxkillf` | kill sessions picked with fzf (multi-select) |

## How to

### Add a plugin

Add a line before `run 'tpack init'` in `tmux.conf`, then press `prefix I`:

```tmux
set -g @plugin 'tmux-plugins/tmux-yank'
```

### Remove a plugin

Delete its `@plugin` line, reload (`prefix r`), then press `prefix M-u`.

## Notes

- `set -g @continuum-restore 'on'` is in the config, but tmux-continuum / tmux-resurrect
  are not installed, so it has no effect.
- Over SSH without a clipboard tool, `y` copies only to the tmux buffer (`prefix ]` to paste).
- On macOS, `/opt/homebrew/bin` is put on tmux's `PATH` so that tpack and plugins can find
  Homebrew tools.
