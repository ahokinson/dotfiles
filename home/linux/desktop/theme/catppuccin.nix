/**
  Select Linux-specific Catppuccin integrations and install the pointer theme
  for graphical sessions.
*/
{ pkgs, ... }:
{
  catppuccin = {
    autoEnable = false;

    fuzzel.enable = true;
    hyprland.enable = true;
    hyprlock.enable = true;
    waybar.enable = true;
    zathura.enable = true;

    gtk.icon.enable = false;
  };

  home.packages = [ pkgs.whitesur-cursors ];

  home.pointerCursor = {
    enable = true;
    name = "WhiteSur-cursors";
    package = pkgs.whitesur-cursors;
    size = 24;
  };
}
