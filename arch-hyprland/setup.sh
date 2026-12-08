#!/bin/bash
set -e
cd "$(dirname "$0")"

sudo pacman -Syu --needed --noconfirm - < packages.txt
sudo pacman -S --needed --noconfirm stow git

for pkg in */; do
  stow -t "$HOME" "${pkg%/}"
done
stow -d .. -t "$HOME" nvim   # shared by every OS: ../nvim

# tmux plugins
[ -d ~/.tmux/plugins/tpm ] || git clone https://github.com/tmux-plugins/tpm ~/.tmux/plugins/tpm
[ -d ~/.config/tmux/plugins/catppuccin/tmux ] || git clone -b v2.1.3 https://github.com/catppuccin/tmux ~/.config/tmux/plugins/catppuccin/tmux
