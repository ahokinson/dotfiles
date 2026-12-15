/**
  Provide the user account, locale, Nix settings, networking, SSH and
  sudo policy shared by all NixOS roles.

  # Requirements

  The host supplies its name and hardware configuration. Override
  `system.stateVersion` for machines installed on a different release.
*/
{ selfPath, lib, ... }:
{
  imports = [
    (selfPath "modules/nixos/core")
    (selfPath "modules/nixos/networking/networkmanager.nix")
    (selfPath "modules/nixos/networking/ssh.nix")
    (selfPath "modules/nixos/security/sudo.nix")
  ];

  system.stateVersion = lib.mkDefault "26.05";
}
