/**
  Enable the COSMIC desktop and greeter, select bundled applications and
  configure firmware updates for workstations.

  The login greeter runs before the user session and needs the session
  directory in its own search path to launch Sway. Remove duplicate desktop
  apps through `excludePackages` only; the core packages are required for
  login.
*/
{
  config,
  lib,
  pkgs,
  ...
}:
{
  services.desktopManager.cosmic.enable = true;
  services.displayManager.cosmic-greeter.enable = true;

  services.greetd.settings.default_session.command = lib.mkForce (
    lib.concatStringsSep " " [
      (lib.getExe' pkgs.coreutils "env")
      ''XCURSOR_THEME="''${XCURSOR_THEME:-Pop}"''
      "XDG_DATA_DIRS=${config.services.displayManager.sessionData.desktops}/share"
      (lib.getExe' config.services.displayManager.cosmic-greeter.package "cosmic-greeter-start")
    ]
  );

  environment.cosmic.excludePackages = with pkgs; [
    cosmic-edit
    cosmic-monitor
    cosmic-player
    cosmic-reader
    cosmic-term
    networkmanagerapplet
  ];

  services.fwupd.enable = true;
  systemd.services.fwupd-refresh = {
    after = [ "polkit.service" ];
    wants = [ "polkit.service" ];
  };
}
