/**
  Offer COSMIC and Sway sessions with audio, printing, containers,
  desktop security services and Home Manager.

  # Requirements

  Supply an EFI system partition and the host's hardware configuration.
  Hosts opt into the NAS mount and local model services separately.
*/
{ selfPath, ... }:
{
  imports = [
    ./base.nix
    (selfPath "modules/nixos/core/audio.nix")
    (selfPath "modules/nixos/core/boot.nix")
    (selfPath "modules/nixos/desktop")
    (selfPath "modules/nixos/security")
    (selfPath "modules/nixos/programs/chromium.nix")
    (selfPath "modules/nixos/services/containers.nix")
    (selfPath "modules/nixos/user/home-manager.nix")
    (selfPath "modules/nixos/services/printing.nix")
  ];
}
