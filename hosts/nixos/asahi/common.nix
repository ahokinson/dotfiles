/**
  Adapt the Linux workstation profile to Apple Silicon. Both machines use iwd,
  early Apple DRM and kernel-matched APFS support. Each host supplies its
  generated disk configuration and local vendor firmware.

  Pure evaluation omits firmware. Switch with `--impure` on the target so
  Asahi can read `/boot/vendorfw`. Leave EFI variables alone and load
  `appledrm` early to avoid resizing the boot splash.

  The APFS driver is read-only by default. Encrypted FileVault volumes are
  unsupported and the driver's optional write support is experimental.
*/
{
  config,
  inputs,
  selfPath,
  ...
}:
{
  imports = [
    inputs.nixos-apple-silicon.nixosModules.apple-silicon-support
    (selfPath "profiles/nixos/workstation.nix")
  ];

  hardware.asahi.enable = true;

  networking.networkmanager.wifi.backend = "iwd";

  boot.loader.efi.canTouchEfiVariables = false;

  boot.initrd.kernelModules = [ "appledrm" ];

  boot.extraModulePackages = [ config.boot.kernelPackages.apfs ];

  local.nix.buildCores = 5;

}
