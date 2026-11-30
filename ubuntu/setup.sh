#!/bin/bash
set -e
cd "$(dirname "$0")"

sudo apt update
sudo apt install -y stow git xclip

# usage: ./setup.sh [pkg ...]   (default: the cross-platform set)
pkgs=("$@")
[ ${#pkgs[@]} -eq 0 ] && pkgs=(nvim tmux kitty btop fastfetch starship)
for pkg in "${pkgs[@]}"; do
  stow -t "$HOME" "$pkg"
done

# tmux plugins
[ -d ~/.tmux/plugins/tpm ] || git clone https://github.com/tmux-plugins/tpm ~/.tmux/plugins/tpm
[ -d ~/.config/tmux/plugins/catppuccin/tmux ] || git clone -b v2.1.3 https://github.com/catppuccin/tmux ~/.config/tmux/plugins/catppuccin/tmux
