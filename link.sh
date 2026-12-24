#!/bin/sh
#
# Create symlinks from $HOME to this repository.
#
#   ./link.sh        create links for the current OS
#   ./link.sh -n     dry run: show what would happen
#
# Existing files are moved to ~/.dotfiles_backup/<timestamp>/ before linking.
# Links to this repository that belong to the other OS are removed.
#
# Set DOTFILES_OS=mac|linux to override OS detection.

set -eu

DOTFILES_DIR=$(cd "$(dirname "$0")" && pwd)
BACKUP_DIR="$HOME/.dotfiles_backup/$(date +%Y%m%d%H%M%S)"
DRY_RUN=0

[ "${1:-}" = "-n" ] && DRY_RUN=1

# ---------------------------------------------------------------------------
# What to link (paths relative to the repository and to $HOME)
# ---------------------------------------------------------------------------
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
.config/alacritty
.config/wezterm
"

MAC="
.config/aerospace
"

LINUX="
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

case "$OS" in
mac) TARGETS="$COMMON $MAC" OTHER="$LINUX $OBSOLETE" ;;
linux) TARGETS="$COMMON $LINUX" OTHER="$MAC $OBSOLETE" ;;
*)
	echo "Unknown DOTFILES_OS: $OS (use mac or linux)" >&2
	exit 1
	;;
esac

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
		echo "unlink  $1 (not used on $OS)"
		run rm "$dst"
	fi
}

echo "dotfiles: $DOTFILES_DIR  os: $OS"

for item in $TARGETS; do
	link "$item"
done

for item in $OTHER; do
	unlink_other "$item"
done
