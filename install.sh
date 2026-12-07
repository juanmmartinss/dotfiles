#!/usr/bin/env bash
set -e

DOTFILES="$HOME/dotfiles"

backup() {
  if [ -e "$1" ] && [ ! -L "$1" ]; then
    echo "Backup $1 -> $1.bak"
    mv "$1" "$1.bak"
  fi
}

link() {
  src="$DOTFILES/$1"
  dst="$HOME/$2"

  backup "$dst"
  ln -sf "$src" "$dst"
}

# Zsh
link shell/zshrc .zshrc

# Bash (se existir no repo)
[ -f "$DOTFILES/shell/bashrc" ] && link shell/bashrc .bashrc

# Neovim
bash "$DOTFILES/scripts/install_neovim.sh"

mkdir -p ~/.config
backup ~/.config/nvim
ln -sfn "$DOTFILES/nvim" ~/.config/nvim

# Tmux
link tmux/tmux.conf .tmux.conf

# Git
link git/gitconfig .gitconfig

# GDB (se existir)
[ -f "$DOTFILES/gdb/gdbinit" ] && link gdb/gdbinit .gdbinit

# --- GNOME Terminal Theme Setup ---
# if [ -f "$DOTFILES/shell/kanagawa_terminal.sh" ]; then
#   echo "Applying terminal colors..."
#   bash "$DOTFILES/shell/kanagawa_terminal.sh"
# fi

echo "✅ Dotfiles installed successfully."
