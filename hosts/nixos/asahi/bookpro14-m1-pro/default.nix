/**
  Run Asahi Linux on the 14-inch M1 Pro MacBook Pro with Retina scaling and
  the NAS mount. Rebuild on the machine to discover its firmware.

  # Deployment

  `sudo nixos-rebuild switch --flake ~/.dotfiles#bookpro14-m1-pro --impure`
*/
{ selfPath, ... }:
{
  networking.hostName = "bookpro14-m1-pro";

  imports = [
    (selfPath "hosts/nixos/asahi/bookpro14-m1-pro/hardware-configuration.nix")
    (selfPath "hosts/nixos/asahi/common.nix")
    (selfPath "modules/nixos/networking/nas-mount.nix")
  ];

  local.splash.panelHeightPx = 1890;

  local.display.scale = "2";
}
