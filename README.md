# dotfiles

Configs per machine. Each Linux folder is a set of GNU Stow packages (`<pkg>/.config/<app>`).
The nvim config is shared by every OS and lives in `nvim/` at the top.

| Folder | Target |
|---|---|
| `nvim/` | nvim, all OSes |
| `arch-hyprland/` | Arch + Hyprland |
| `ubuntu/` | Ubuntu |
| `wsl/` | WSL |
| `windows-configs/` | Windows (komorebi, yasb, AHK, PowerShell) |

## Linux / WSL

```bash
git clone https://github.com/Srindot/.dotfiles.git ~/dotfiles
cd ~/dotfiles/<folder>
./setup.sh            # arch: installs packages.txt, stows everything
                      # ubuntu: stows nvim vscode kitty btop fastfetch starship zathura (tmux: ./setup.sh tmux)
./setup.sh nvim tmux  # ubuntu: stow only these
```

Manual: `stow -d ~/dotfiles/<folder> -t ~ <pkg>`, nvim: `stow -d ~/dotfiles -t ~ nvim` (WSL has no setup.sh, use these)

tmux needs TPM and catppuccin (`./setup.sh tmux` clones both):

```bash
git clone https://github.com/tmux-plugins/tpm ~/.tmux/plugins/tpm
git clone -b v2.1.3 https://github.com/catppuccin/tmux ~/.config/tmux/plugins/catppuccin/tmux
```

## Windows

No stow. Symlink from an elevated PowerShell:

```powershell
New-Item -ItemType SymbolicLink -Path "$env:LOCALAPPDATA\nvim" -Target "$HOME\dotfiles\nvim\.config\nvim"
New-Item -ItemType SymbolicLink -Path $PROFILE -Target "$HOME\dotfiles\windows-configs\powershell\Microsoft.PowerShell_profile.ps1"
```

Same pattern for `komorebi/`, `yasb/`, `ahk/`.

## Notes

- nvim: lazy.nvim, leader `Space`. `F1` opens the key cheat sheet. OS checks are inline (`has("win32")`): clipboard tool is auto-detected (xclip / wl-clipboard / win32yank or clip.exe / Windows built in), vimtex uses zathura or SumatraPDF, the terminal uses pwsh on Windows. All keymaps listed at the top of `lua/srindot/remap.lua`; press `Space` and wait for the which-key menu.
- VS Code: uses the same nvim config through vscode-neovim (`vim.g.vscode` branch in `remap.lua`, only nvim-surround loads there). Extensions: `ubuntu/vscode-extensions.txt`.
- `create_hotspot.sh`: `HOTSPOT_PASS=... ./create_hotspot.sh [ssid] [iface]`
