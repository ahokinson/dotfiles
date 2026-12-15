/**
  Apply the headless appliance profile to a Raspberry Pi 4. The installer SD
  card must retain the `FIRMWARE` and `NIXOS_SD` filesystem labels.

  The installer runs from the SD card itself. Preserve its partitions when
  switching configurations; disko only manages the NAS's separate SSD.
*/
{ inputs, selfPath, ... }:
{
  imports = [
    inputs.nixos-raspberrypi.nixosModules.raspberry-pi-4.base
    (selfPath "profiles/nixos/appliance.nix")
  ];

  fileSystems."/boot/firmware" = {
    device = "/dev/disk/by-label/FIRMWARE";
    fsType = "vfat";
    options = [
      "noatime"
      "noauto"
      "x-systemd.automount"
      "x-systemd.idle-timeout=1min"
    ];
  };
  fileSystems."/" = {
    device = "/dev/disk/by-label/NIXOS_SD";
    fsType = "ext4";
    options = [ "noatime" ];
  };

  local.nix.buildCores = 2;
}
