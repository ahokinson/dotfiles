/**
  Set the appearance shared by the COSMIC desktop and greeter, including fonts
  and Mocha colors.
*/
{ selfPath, pkgs, ... }:
let
  sharedFonts = import (selfPath "shared/theme/fonts.nix") { inherit pkgs; };
  inherit (import ./ron.nix) ronOptional ronEnum;

  radius = n: {
    __type = "tuple";
    value = [
      n
      n
      n
      n
    ];
  };
in
{
  wayland.desktopManager.cosmic.appearance = {
    theme = {
      mode = "dark";
      dark = {
        accent = ronOptional {
          red = 0.537255;
          green = 0.705882;
          blue = 0.980392;
        };
        bg_color = ronOptional {
          red = 0.117647;
          green = 0.117647;
          blue = 0.180392;
          alpha = 0.867;
        };

        corner_radii = {
          radius_0 = radius 0.0;
          radius_xs = radius 0.0;
          radius_s = radius 0.0;
          radius_m = radius 0.0;
          radius_l = radius 0.0;
          radius_xl = radius 0.0;
        };
      };
    };

    toolkit = {
      apply_theme_global = false;

      interface_density = ronEnum "Compact";
      header_size = ronEnum "Compact";

      interface_font = {
        family = sharedFonts.generalFamily;
        stretch = ronEnum "Normal";
        style = ronEnum "Normal";
        weight = ronEnum "Normal";
      };
      monospace_font = {
        family = sharedFonts.monoFamily;
        stretch = ronEnum "Normal";
        style = ronEnum "Normal";
        weight = ronEnum "Normal";
      };
    };
  };
}
