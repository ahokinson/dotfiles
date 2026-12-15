/**
  Configure CUPS and the Brother printer with Avahi discovery. Use the
  declared queue rather than a second automatically discovered queue.

  Queue setup is best effort on each switch because the printer may be
  offline. Use `localhost:631` for manual administration. The CUPS package
  omits the redundant desktop entry because COSMIC ignores its user-level
  override.
*/
{
  lib,
  pkgs,
  selfPath,
  ...
}:
{
  imports = [ (selfPath "modules/nixos/networking/mdns.nix") ];

  services.printing = {
    enable = true;
    drivers = [ pkgs.brlaser ];

    browsed.enable = false;

    package = pkgs.cups.overrideAttrs (old: {
      postInstall = (old.postInstall or "") + ''
        rm -f $out/share/applications/cups.desktop
      '';
    });
  };

  hardware.printers = {
    ensureDefaultPrinter = "Brother_MFC-L2710DW_series";
    ensurePrinters = [
      {
        name = "Brother_MFC-L2710DW_series";
        description = "Brother MFC-L2710DW series";
        deviceUri = "ipp://BRW5C6199625692.local:631/ipp/print";
        model = "everywhere";
      }
    ];
  };

  systemd.services.ensure-printers = {
    serviceConfig.RemainAfterExit = lib.mkForce false;
    script = lib.mkMerge [
      (lib.mkBefore "set +e\n")
      (lib.mkAfter "\nexit 0\n")
    ];
  };
}
