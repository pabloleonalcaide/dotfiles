#!/usr/bin/env bash
# Links ~/.zshrc to zsh/.zshrc in this repo. Idempotent; backs up an existing real file first.
set -euo pipefail

DOTFILES="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
target="$HOME/.zshrc"
source_file="$DOTFILES/zsh/.zshrc"

if [ -L "$target" ] && [ "$(readlink "$target")" = "$source_file" ]; then
  echo "~/.zshrc already points to $source_file"
  exit 0
fi

if [ -e "$target" ] || [ -L "$target" ]; then
  backup="$target.bak.$(date +%Y%m%d%H%M%S)"
  mv "$target" "$backup"
  echo "Backed up existing ~/.zshrc to $backup"
fi

ln -s "$source_file" "$target"
echo "Linked ~/.zshrc -> $source_file"
