/**
  Run Asahi Linux on the M1 Max Mac Studio with the NAS mount and local model
  services. Rebuild on the machine to discover its firmware.

  # Deployment

  `sudo nixos-rebuild switch --flake ~/.dotfiles#studio-m1-max --impure`
*/
{ selfPath, ... }:
{
  networking.hostName = "studio-m1-max";

  imports = [
    (selfPath "hosts/nixos/asahi/studio-m1-max/hardware-configuration.nix")
    (selfPath "hosts/nixos/asahi/common.nix")
    (selfPath "modules/nixos/networking/nas-mount.nix")
    (selfPath "modules/nixos/services/llm.nix")
  ];
}
