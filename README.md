# dotfiles

I use [one Nix flake](flake.nix) for six machines. Home Manager keeps my
shell, terminal, and development tools consistent across macOS and NixOS.
The two M1 Macs dual-boot macOS and Asahi Linux.

## Machines

| Machine | macOS | NixOS |
| --- | --- | --- |
| Framework 13 | | [Ryzen AI 7 350](hosts/nixos/x86_64/framework13-amd-ryzen) |
| MacBook Pro 14″ | [M1 Pro](hosts/darwin/macbookpro14-m1-pro) | [Asahi](hosts/nixos/asahi/bookpro14-m1-pro) |
| Mac Studio | [M1 Max](hosts/darwin/macstudio-m1-max) | [Asahi](hosts/nixos/asahi/studio-m1-max) |
| MacBook Pro 16″ | [M5 · work](hosts/darwin/macbookpro16-m5) | |
| Raspberry Pi 4 × 2 | | [Pi-hole](hosts/nixos/raspberry-pi/pi-hole) · [NAS](hosts/nixos/raspberry-pi/pi-nas) |

## Setup

- [Zsh](home/common/shell/zsh), [Ghostty](home/common/terminal/ghostty), [tmux](home/common/terminal/tmux), and [Neovim](home/common/development/editors/nvim)
- [yabai](modules/darwin/services/yabai.nix) on macOS; [COSMIC](home/linux/desktop/sessions/cosmic) and [Sway](home/linux/desktop/sessions/sway) on Linux
- [Catppuccin Mocha](shared/theme/palette.nix), [fonts](shared/theme/fonts.nix), and [wallpapers](home/common/assets/wallpaper)

[Profiles](profiles) combine [system modules](modules) into workstations
and headless appliances. My [Home Manager configs](home) are split into
shared and platform-specific settings. Custom packages and patches live in
[overlays](overlays).

## Rebuild

I keep this repo at `~/.dotfiles`. On workstations, [nh](home/common/infrastructure/nix/nh.nix)
uses the local hostname to select the configuration.

```sh
nh darwin switch          # macOS
nh os switch              # Framework
nh os switch -- --impure  # Asahi needs local firmware
```

I [rebuild the Pis locally over SSH](hosts/nixos/raspberry-pi/README.md).
