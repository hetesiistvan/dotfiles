#!/usr/bin/env bash
# Symlinks the dotfiles into $HOME using GNU Stow.
# Usage: ./install.sh [package...]
#   Without arguments, reads package names (one per line) from ./packages;
#   if that file does not exist, installs all packages.
#   See packages.example for the file format.
set -euo pipefail

cd "$(dirname "$0")"

if ! command -v stow >/dev/null 2>&1; then
    echo "GNU Stow is not installed (brew install stow)." >&2
    exit 1
fi

if [ "$#" -gt 0 ]; then
    packages=("$@")
else
    if [[ -f packages ]]; then
        mapfile -t packages <packages
    else
        packages=(ghostty kitty nvim opencode starship tmux yazi shell_settings)
    fi
fi

for package in "${packages[@]}"; do
    echo "Installing ${package}..."
    stow --restow --target="$HOME" "$package"
done
