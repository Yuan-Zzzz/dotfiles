#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
TARGET="${DOTFILES_TARGET:-$HOME}"

link_path() {
  local src="$1"
  local dest="$2"

  mkdir -p "$(dirname "$dest")"

  if [ -e "$dest" ] || [ -L "$dest" ]; then
    if [ -L "$dest" ] && [ "$(readlink "$dest")" = "$src" ]; then
      echo "skip  $dest"
      return
    fi
    echo "backup $dest -> ${dest}.bak"
    mv "$dest" "${dest}.bak"
  fi

  ln -s "$src" "$dest"
  echo "link  $dest -> $src"
}

echo "Installing dotfiles to $TARGET"
echo "Source: $ROOT/home"
echo

link_path "$ROOT/home/.zshrc" "$TARGET/.zshrc"
link_path "$ROOT/home/.zprofile" "$TARGET/.zprofile"
link_path "$ROOT/home/.bashrc" "$TARGET/.bashrc"
link_path "$ROOT/home/.bash_profile" "$TARGET/.bash_profile"
link_path "$ROOT/home/.tmux.conf" "$TARGET/.tmux.conf"
link_path "$ROOT/home/.config/starship.toml" "$TARGET/.config/starship.toml"
link_path "$ROOT/home/.config/nvim" "$TARGET/.config/nvim"
link_path "$ROOT/home/.config/ghostty" "$TARGET/.config/ghostty"

if [ ! -f "$TARGET/.zshrc.local" ] && [ -f "$ROOT/home/.zshrc.local.example" ]; then
  cp "$ROOT/home/.zshrc.local.example" "$TARGET/.zshrc.local"
  echo "created $TARGET/.zshrc.local from example"
fi

echo
echo "Done. Restart your shell or run: source ~/.zshrc"
