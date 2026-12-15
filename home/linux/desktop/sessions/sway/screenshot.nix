/**
  Install grim and slurp and create the output directory used by Sway's
  screenshot shortcuts.
*/
{ pkgs, ... }:
{
  home.packages = [
    pkgs.grim
    pkgs.slurp
  ];

  home.file."Pictures/Screenshots/.keep".text = "";
}
