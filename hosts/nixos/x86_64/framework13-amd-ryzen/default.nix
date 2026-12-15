/**
  Framework Laptop 13 with Ryzen AI 7 350 (Strix Point, A7 board). Load the
  generated hardware configuration and enable the NAS mount and local model
  services.

  # Deployment

  `sudo nixos-rebuild switch --flake ~/.dotfiles#framework13-amd-ryzen`

  Early AMD graphics avoids resizing Plymouth. Disable Wi-Fi power saving for
  the MT7925 to keep the link working after suspend.
*/
{ inputs, selfPath, ... }:
{
  networking.hostName = "framework13-amd-ryzen";

  imports = [
    inputs.nixos-hardware.nixosModules.framework-amd-ai-300-series
    (selfPath "hosts/nixos/x86_64/framework13-amd-ryzen/hardware-configuration.nix")
    (selfPath "profiles/nixos/workstation.nix")
    (selfPath "modules/nixos/networking/nas-mount.nix")
    (selfPath "modules/nixos/services/llm.nix")
  ];

  boot.initrd.kernelModules = [ "amdgpu" ];

  networking.networkmanager.wifi.powersave = false;

  local.display.scale = "1.58";
}
