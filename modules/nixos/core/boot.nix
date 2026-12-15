/**
  Configure systemd-boot for EFI workstations. The separate splash module owns
  Plymouth and quiet boot parameters.
*/
{ lib, ... }:
{
  boot.loader.systemd-boot.enable = true;

  boot.loader.efi.canTouchEfiVariables = lib.mkDefault true;

  boot.loader.systemd-boot.configurationLimit = 10;

  boot.loader.timeout = 0;
}
