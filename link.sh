#!/bin/sh
#
# Create symlinks from $HOME to this repository.
#
#   ./link.sh             create links for the current OS
#   ./link.sh -n          dry run: show what would happen
#   ./link.sh --headless  no GUI: skip window manager / terminal emulator configs
#   ./link.sh --gui       force GUI configs (on Linux without i3/Xorg installed)
#
# Options can be combined, e.g. `./link.sh -n --headless`.
#
# Existing files are moved to ~/.dotfiles_backup/<timestamp>/ before linking.
# Links to this repository that are not used in the current setup are removed.
#
# Environment overrides: DOTFILES_OS=mac|linux, DOTFILES_PROFILE=gui|headless

set -eu

DOTFILES_DIR=$(cd "$(dirname "$0")" && pwd)
BACKUP_DIR="$HOME/.dotfiles_backup/$(date +%Y%m%d%H%M%S)"
DRY_RUN=0
PROFILE=${DOTFILES_PROFILE:-}

for arg in "$@"; do
	case "$arg" in
	-n) DRY_RUN=1 ;;
	--headless) PROFILE=headless ;;
	--gui) PROFILE=gui ;;
	-h | --help)
		sed -n '2,15p' "$0" | sed 's/^# \{0,1\}//'
		exit 0
		;;
	*)
		echo "Unknown option: $arg (see --help)" >&2
		exit 1
		;;
	esac
done

# ---------------------------------------------------------------------------
# What to link (paths relative to the repository and to $HOME)
# ---------------------------------------------------------------------------

# Every machine (CLI tools)
COMMON="
.zshrc
.zprofile
.bashrc
.bash_profile
.aliases
.fzf.zsh
.fzf.bash
.config/nvim
.config/tmux
.config/prompt
"

# Machines with a GUI (terminal emulators)
GUI_COMMON="
.config/alacritty
.config/wezterm
"

# macOS
MAC_GUI="
.config/aerospace
"

# Linux desktop (X11 / i3)
LINUX_GUI="
.xinitrc
.Xmodmap
.config/i3
.config/polybar
.config/rofi
.config/nitrogen
.config/greenclip.toml
"

# Links created by older versions of this script that are no longer managed.
OBSOLETE="
.gitignore
.config/yabai
.config/skhd
"

# ---------------------------------------------------------------------------

if [ -n "${DOTFILES_OS:-}" ]; then
	OS=$DOTFILES_OS
else
	case "$(uname -s)" in
	Darwin) OS=mac ;;
	Linux) OS=linux ;;
	*)
		echo "Unsupported OS: $(uname -s)" >&2
		exit 1
		;;
	esac
fi

# GUI detection: macOS always has one. On Linux, look for an installed
# X server / i3 rather than $DISPLAY (which is empty over SSH).
if [ -z "$PROFILE" ]; then
	if [ "$OS" = mac ]; then
		PROFILE=gui
	elif command -v i3 >/dev/null 2>&1 || command -v Xorg >/dev/null 2>&1 ||
		command -v startx >/dev/null 2>&1; then
		PROFILE=gui
	else
		PROFILE=headless
	fi
fi

case "$OS:$PROFILE" in
mac:gui) TARGETS="$COMMON $GUI_COMMON $MAC_GUI" OTHER="$LINUX_GUI" ;;
mac:headless) TARGETS="$COMMON" OTHER="$GUI_COMMON $MAC_GUI $LINUX_GUI" ;;
linux:gui) TARGETS="$COMMON $GUI_COMMON $LINUX_GUI" OTHER="$MAC_GUI" ;;
linux:headless) TARGETS="$COMMON" OTHER="$GUI_COMMON $MAC_GUI $LINUX_GUI" ;;
*)
	echo "Unknown OS/profile: $OS/$PROFILE (OS: mac|linux, profile: gui|headless)" >&2
	exit 1
	;;
esac
OTHER="$OTHER $OBSOLETE"

run() {
	if [ "$DRY_RUN" -eq 1 ]; then
		echo "    (dry-run) $*"
	else
		"$@"
	fi
}

link() {
	src="$DOTFILES_DIR/$1"
	dst="$HOME/$1"

	if [ ! -e "$src" ]; then
		echo "skip    $1 (not in repository)"
		return
	fi

	if [ -L "$dst" ] && [ "$(readlink "$dst")" = "$src" ]; then
		echo "ok      $1"
		return
	fi

	if [ -e "$dst" ] || [ -L "$dst" ]; then
		echo "backup  $1 -> $BACKUP_DIR/$1"
		run mkdir -p "$(dirname "$BACKUP_DIR/$1")"
		run mv "$dst" "$BACKUP_DIR/$1"
	fi

	echo "link    $1"
	run mkdir -p "$(dirname "$dst")"
	run ln -s "$src" "$dst"
}

# Remove a link only if it points into this repository.
unlink_other() {
	src="$DOTFILES_DIR/$1"
	dst="$HOME/$1"

	if [ -L "$dst" ] && [ "$(readlink "$dst")" = "$src" ]; then
		echo "unlink  $1 (not used on $OS/$PROFILE)"
		run rm "$dst"
	fi
}

echo "dotfiles: $DOTFILES_DIR  os: $OS  profile: $PROFILE"

for item in $TARGETS; do
	link "$item"
done

for item in $OTHER; do
	unlink_other "$item"
done
