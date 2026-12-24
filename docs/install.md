# Setup

[← README](../README.md) · [Neovim](nvim.md)

How to set up a new macOS or Linux machine with these dotfiles.

1. Install the software below
2. `git clone https://github.com/shunta0213/dotfiles.git ~/dotfiles`
3. `cd ~/dotfiles && ./link.sh -n` (dry run), then `./link.sh`
   (servers without a GUI: see [Headless Linux](#headless-linux-server--no-gui))
4. Do the [first launch](#first-launch) steps

---

## Required software

### Common (macOS / Linux)

| Software | Used by | Notes |
| --- | --- | --- |
| git, curl, unzip | everything | mason.nvim needs curl / unzip |
| zsh | `.zshrc` | set as login shell: `chsh -s "$(which zsh)"` |
| Neovim **0.11+** | `.config/nvim` | uses `vim.lsp.config` (tested on 0.13) |
| C compiler, make | nvim-treesitter, LuaSnip | Xcode CLT on macOS, `base-devel` / `build-essential` on Linux |
| ripgrep | Telescope `live_grep` | |
| fd | Telescope `find_files` (faster, respects .gitignore) | |
| Node.js 20+, npm | copilot.vim, mason (jsonls), markdown-preview | installed through anyenv → nodenv |
| tmux, [tpack](https://github.com/tmuxpack/tpack) | `.config/tmux` | plugin manager |
| fzf **0.48+** | `.fzf.zsh`, `.fzf.bash` | older versions also work (fallback) |
| ghq | `Ctrl-]` in zsh | |
| anyenv | `.zshrc` | language version manager |
| Nerd Font (Hack Nerd Font Mono) | alacritty, nvim icons | |

### Optional

| Software | Used by |
| --- | --- |
| stylua, prettier, go (gofmt) | format-on-save in nvim (lua / js,ts / go) |
| ImageMagick, Ghostscript, poppler | pdfreader.nvim (image mode needs a Kitty-graphics terminal) |
| alacritty / wezterm | terminal emulator configs |
| pnpm, flutter, gcloud, nim, dart | loaded by `.zshrc` only when installed |

### macOS only

| Software | Used by |
| --- | --- |
| [Homebrew](https://brew.sh) | package manager |
| [AeroSpace](https://github.com/nikitabobko/AeroSpace) | window manager (`.config/aerospace`) |
| iTerm2 | terminal (AeroSpace bindings open it) |

### Linux only

| Software | Used by |
| --- | --- |
| xorg-xinit | `.xinitrc` |
| i3 | window manager (`.config/i3`) |
| polybar, rofi, nitrogen, greenclip | bar / launcher / wallpaper / clipboard |
| fcitx | Japanese input (`.xinitrc`) |
| xclip or wl-clipboard | tmux copy, nvim `clipboard=unnamedplus` |

---

## Install commands

### macOS

```bash
xcode-select --install
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"

brew install git neovim tmux fzf ghq ripgrep fd anyenv stylua go \
  imagemagick ghostscript poppler
brew install tmuxpack/tpack/tpack
brew install --cask nikitabobko/tap/aerospace iterm2 font-hack-nerd-font
```

### Arch Linux

```bash
sudo pacman -S --needed base-devel git curl unzip zsh neovim tmux fzf ripgrep fd go \
  stylua imagemagick ghostscript poppler xclip \
  xorg-xinit i3-wm polybar rofi nitrogen fcitx5-im ttf-hack-nerd
yay -S tpack-bin ghq anyenv rofi-greenclip
```

### Ubuntu / Debian

```bash
sudo apt install build-essential git curl unzip zsh tmux fzf ripgrep fd-find golang \
  imagemagick ghostscript poppler-utils xclip
# Neovim in apt is often too old: use the release tarball or AppImage
#   https://github.com/neovim/neovim/releases
# tpack: download the .deb from https://github.com/tmuxpack/tpack/releases/latest
# ghq:    go install github.com/x-motemen/ghq@latest
# fd is installed as `fdfind`: ln -s "$(which fdfind)" ~/.local/bin/fd
# anyenv: git clone https://github.com/anyenv/anyenv ~/.anyenv
```

### Headless Linux (server / no GUI)

Only the CLI tools are needed. Skip the "Linux only" GUI packages, alacritty / wezterm,
and the pdfreader image tools.

```bash
# Arch
sudo pacman -S --needed base-devel git curl unzip zsh neovim tmux fzf ripgrep fd go stylua
yay -S tpack-bin ghq anyenv
# Ubuntu / Debian: same as above, without imagemagick / ghostscript / poppler-utils / xclip
```

`link.sh` picks the headless profile automatically when none of `i3`, `Xorg`, `startx`
is installed. To choose explicitly:

```bash
./link.sh --headless   # CLI configs only (shell, nvim, tmux, prompt)
./link.sh --gui        # also window manager / terminal emulator configs
```

Clipboard over SSH: Neovim falls back to OSC 52 when no clipboard tool is installed,
so `"+y` copies to the local machine's clipboard (the terminal must allow OSC 52).
tmux copies to its own buffer in that case.

### Node.js (all platforms)

```bash
anyenv install --init
anyenv install nodenv
exec $SHELL -l
nodenv install 22.12.0 && nodenv global 22.12.0   # any 20+ version
npm install -g prettier                            # optional
```

---

## First launch

| What | How |
| --- | --- |
| Neovim plugins | start `nvim`: lazy.nvim installs plugins (versions pinned in `lazy-lock.json`), treesitter parsers and LSP servers are installed automatically |
| Copilot | `:Copilot setup` in nvim |
| tmux plugins | start tmux: tpack installs the plugins |
| AeroSpace | open it once and allow Accessibility in System Settings |
| Machine-specific shell settings | put them in `~/.zshrc.local` (not tracked) |

## Updating

```bash
cd ~/dotfiles && git pull && ./link.sh
```

In nvim, `:Lazy sync` updates plugins; commit the changed `lazy-lock.json`
so other machines get the same versions (`:Lazy restore`).
