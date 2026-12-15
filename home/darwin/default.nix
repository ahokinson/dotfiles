/**
  Compose the macOS user environment and create the screenshot directory
  expected by the system capture preferences.
*/
{
  imports = [
    ./apps
    ./desktop/wallpaper.nix
    ./development
    ./theme/catppuccin.nix
  ];

  home.file."Pictures/Screenshots/.keep".text = "";
}
