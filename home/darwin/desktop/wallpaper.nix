/**
  Link the Mac wallpaper under `~/Pictures/Wallpapers` and apply it with
  `desktoppr` in the user's session during activation.

  The operation needs a live Finder session. `desktoppr` uses NSWorkspace to
  update multiple displays more reliably than System Events.
*/
{
  selfPath,
  config,
  lib,
  pkgs,
  ...
}:
let
  wallpaper = selfPath "home/common/assets/wallpaper/mac.jpg";
  wallpaperPath = "${config.home.homeDirectory}/Pictures/Wallpapers/mac.jpg";
in
{
  home.packages = [ pkgs.desktoppr ];

  home.file."Pictures/Wallpapers/mac.jpg".source = wallpaper;

  home.activation.setWallpaper = lib.hm.dag.entryAfter [ "writeBoundary" ] ''
    run ${pkgs.desktoppr}/bin/desktoppr "${wallpaperPath}"
  '';
}
