/**
  Choose the workstation wallpaper for both the COSMIC user session and
  greeter according to the host's Asahi status.
*/
{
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
  wayland.desktopManager.cosmic.wallpapers = [
    {
      output = "all";
      source = {
        __type = "enum";
        variant = "Path";
        value = [ wallpaper ];
      };

      filter_by_theme = false;
      filter_method = {
        __type = "enum";
        variant = "Lanczos";
      };
      rotation_frequency = 0;
      sampling_method = {
        __type = "enum";
        variant = "Alphanumeric";
      };
      scaling_mode = {
        __type = "enum";
        variant = "Zoom";
      };
    }
  ];
}
