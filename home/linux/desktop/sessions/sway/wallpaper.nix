/**
  Choose the Asahi or generic Linux wallpaper and launch it with the Sway
  session.

  The compositor spawns `swaybg` for the configured output. Install it
  explicitly so it is available in the session.
*/
{
  pkgs,
  selfPath,
  hostFacts,
  ...
}:
let
  inherit (hostFacts) isApple;
  wallpaper = selfPath (
    if isApple then "home/common/assets/wallpaper/asahi.jpg" else "home/common/assets/wallpaper/nix.jpg"
  );
in
{
  home.packages = [ pkgs.swaybg ];

  wayland.windowManager.sway.extraConfig = ''
    output "*" bg ${wallpaper} fill
  '';
}
