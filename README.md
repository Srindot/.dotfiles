# dotfiles

Configs per machine. Each Linux folder is a set of GNU Stow packages (`<pkg>/.config/<app>`).

| Folder | Target |
|---|---|
| `arch-hyprland/` | Arch + Hyprland |
| `ubuntu/` | Ubuntu |
| `wsl/` | WSL |
| `windows-configs/` | Windows (komorebi, yasb, AHK, PowerShell, nvim) |
| `hyprland-igpu/` | old Arch iGPU setup, unmaintained |

## Linux / WSL

```bash
git clone https://github.com/Srindot/.dotfiles.git ~/dotfiles
cd ~/dotfiles/<folder>
./setup.sh            # arch: installs packages.txt, stows everything
                      # ubuntu: stows nvim tmux kitty btop fastfetch starship
./setup.sh nvim tmux  # ubuntu: stow only these
```

Manual: `stow -d ~/dotfiles/<folder> -t ~ <pkg>`

tmux needs TPM and catppuccin (`setup.sh` clones both):

```bash
git clone https://github.com/tmux-plugins/tpm ~/.tmux/plugins/tpm
git clone -b v2.1.3 https://github.com/catppuccin/tmux ~/.config/tmux/plugins/catppuccin/tmux
```

## Windows

No stow. Symlink from an elevated PowerShell:

```powershell
New-Item -ItemType SymbolicLink -Path "$env:LOCALAPPDATA\nvim" -Target "$HOME\dotfiles\windows-configs\nvim"
New-Item -ItemType SymbolicLink -Path $PROFILE -Target "$HOME\dotfiles\windows-configs\powershell\Microsoft.PowerShell_profile.ps1"
```

Same pattern for `komorebi/`, `yasb/`, `ahk/`.

## Notes

- nvim: lazy.nvim, leader is `Space`. Keymaps are listed at the top of `lua/srindot/remap.lua`.
- `create_hotspot.sh`: `HOTSPOT_PASS=... ./create_hotspot.sh [ssid] [iface]`
