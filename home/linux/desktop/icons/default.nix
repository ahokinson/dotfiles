/**
  Install application icons and the launcher logo as a WhiteSur-dark
  child theme selected by both GTK and COSMIC.

  GTK and COSMIC search icon directories in different orders. A child theme
  with explicit inheritance overrides the parent consistently, including on
  HiDPI displays.
*/
{
  inputs,
  selfPath,
  lib,
  pkgs,
  hostFacts,
  ...
}:
let
  dockApps = import (selfPath "shared/theme/dock-apps.nix");
  inherit (import (selfPath "home/common/theme/icons.nix") { inherit inputs pkgs selfPath; }) mkIcon;
  svg = import ./svg.nix { inherit pkgs selfPath hostFacts; };

  themeName = "WhiteSur-dark-catppuccin";

  logo = svg.logo { onDark = false; };

  indexTheme = pkgs.writeText "index.theme" ''
    [Icon Theme]
    Name=${themeName}
    Comment=WhiteSur-dark with Catppuccin Mocha icons for this repo's apps
    Inherits=WhiteSur-dark,hicolor
    Directories=apps/scalable,apps@2x/scalable
    ScaledDirectories=apps@2x/scalable

    [apps/scalable]
    Size=64
    MinSize=8
    MaxSize=512
    Context=Applications
    Type=Scalable

    [apps@2x/scalable]
    Size=64
    Scale=2
    MinSize=8
    MaxSize=512
    Context=Applications
    Type=Scalable
  '';

  install = name: source: ''
    install -Dm444 ${source} "$dir/apps/scalable/${name}.svg"
    install -Dm444 ${source} "$dir/apps@2x/scalable/${name}.svg"
  '';

  package = pkgs.runCommand "whitesur-dark-catppuccin-icon-theme" { } ''
    dir="$out/share/icons/${themeName}"
    install -Dm444 ${indexTheme} "$dir/index.theme"

    ${install "com.system76.CosmicAppLibrary" logo}
    ${lib.concatMapStrings (
      app:
      let
        tile = mkIcon (
          {
            name = app.linuxIconName;
            glyph = app.simpleIcon;
            inherit (app) hue;
          }
          // lib.optionalAttrs (app.vendoredIcon or false) {
            glyphDir = selfPath "home/common/assets";
          }
        );
      in
      lib.concatMapStrings (name: install name tile) (
        [ app.linuxIconName ] ++ (app.extraLinuxIconNames or [ ])
      )
    ) (builtins.attrValues dockApps)}
  '';
in
{
  gtk.iconTheme = {
    name = themeName;
    inherit package;
  };

  wayland.desktopManager.cosmic.appearance.toolkit.icon_theme = themeName;

  home.packages = [ pkgs.whitesur-icon-theme ];
}
