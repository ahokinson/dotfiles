/**
  Register Sway alongside COSMIC and expose the built-in panel scale to Home
  Manager through `hostFacts.displayScale`.

  COSMIC supplies graphics, polkit and portals. The greeter needs an absolute
  executable path, so the custom session replaces the upstream relative
  `Exec=sway` entry rather than adding a second one.
*/
{
  lib,
  pkgs,
  username,
  ...
}:
let
  swaySession =
    (pkgs.writeTextDir "share/wayland-sessions/sway.desktop" ''
      [Desktop Entry]
      Name=Sway
      Comment=An i3-compatible Wayland compositor
      Exec=${lib.getExe pkgs.sway}
      Type=Application
      DesktopNames=sway
    '').overrideAttrs
      (_: {
        passthru.providedSessions = [ "sway" ];
      });
in
{
  options.local.display.scale = lib.mkOption {
    type = lib.types.str;
    default = "1";
    example = "1.5";
    description = ''
      Sway output scale (home/linux/desktop/sessions/sway/compositor.nix)
      applied to this host's built-in panel (eDP-1) only - external
      monitors stay at native scale until profiled individually.
    '';
  };

  config = {
    programs.sway.enable = true;
    programs.sway.package = null;
    programs.sway.extraPackages = lib.mkForce [ ];

    environment.systemPackages = [ pkgs.sway ];
    services.displayManager.sessionPackages = [ swaySession ];

    services.udev.packages = [
      pkgs.brightnessctl
      pkgs.swayosd
    ];
    users.users.${username}.extraGroups = [ "video" ];
  };
}
