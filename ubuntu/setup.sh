#!/bin/bash
set -e
cd "$(dirname "$0")"

sudo apt update
sudo apt install -y stow git xclip

# usage: ./setup.sh [pkg ...]   (default: the cross-platform set)
pkgs=("$@")
[ ${#pkgs[@]} -eq 0 ] && pkgs=(nvim vscode kitty btop fastfetch starship zathura)
for pkg in "${pkgs[@]}"; do
  if [ "$pkg" = nvim ]; then
    stow -d .. -t "$HOME" nvim   # shared by every OS: ../nvim
  else
    stow -t "$HOME" "$pkg"
  fi
done

# tmux plugins (only when tmux is being stowed)
if [[ " ${pkgs[*]} " == *" tmux "* ]]; then
    [ -d ~/.tmux/plugins/tpm ] || git clone https://github.com/tmux-plugins/tpm ~/.tmux/plugins/tpm
    [ -d ~/.config/tmux/plugins/catppuccin/tmux ] || git clone -b v2.1.3 https://github.com/catppuccin/tmux ~/.config/tmux/plugins/catppuccin/tmux
fi
