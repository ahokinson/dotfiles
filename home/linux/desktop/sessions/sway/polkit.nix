/**
  Start the GNOME authentication agent in Sway so the system polkit daemon can
  request authorization interactively.
*/
{ pkgs, ... }:
{
  wayland.windowManager.sway.extraConfig = ''
    exec ${pkgs.polkit_gnome}/libexec/polkit-gnome-authentication-agent-1
  '';
}
