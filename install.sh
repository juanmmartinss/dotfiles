#!/usr/bin/env bash
set -euo pipefail

DOTFILES="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"

backup() {
  local target="$1"
  local backup_path="${target}.bak"
  local suffix=1

  if [[ -e "$target" || -L "$target" ]]; then
    while [[ -e "$backup_path" || -L "$backup_path" ]]; do
      backup_path="${target}.bak.${suffix}"
      suffix=$((suffix + 1))
    done

    echo "Backup $target -> $backup_path"
    mv -- "$target" "$backup_path"
  fi
}

link() {
  local src="$DOTFILES/$1"
  local dst="$HOME/$2"

  if [[ ! -e "$src" ]]; then
    echo "Source file not found: $src" >&2
    return 1
  fi

  backup "$dst"
  ln -sf "$src" "$dst"
}

# Zsh
link shell/zshrc .zshrc

# Bash (se existir no repo)
if [[ -f "$DOTFILES/shell/bashrc" ]]; then
  link shell/bashrc .bashrc
fi

# Neovim
bash "$DOTFILES/scripts/install_nvim.sh"

mkdir -p "$HOME/.config"
backup "$HOME/.config/nvim"
ln -sfn "$DOTFILES/nvim" "$HOME/.config/nvim"

# Tmux
link tmux/tmux.conf .tmux.conf

# Git
link git/gitconfig .gitconfig

# GDB (se existir)
if [[ -f "$DOTFILES/gdb/gdbinit" ]]; then
  link gdb/gdbinit .gdbinit
fi

# --- GNOME Terminal Theme Setup ---
# if [ -f "$DOTFILES/shell/kanagawa_terminal.sh" ]; then
#   echo "Applying terminal colors..."
#   bash "$DOTFILES/shell/kanagawa_terminal.sh"
# fi

echo "✅ Dotfiles installed successfully."
