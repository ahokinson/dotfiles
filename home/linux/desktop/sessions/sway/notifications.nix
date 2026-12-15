/**
  Run Mako for Wayland notifications and apply the shared Mocha palette.
*/
{ selfPath, ... }:
let
  palette = import (selfPath "shared/theme/palette.nix");
in
{
  catppuccin.mako.accent = "blue";
  services.mako = {
    enable = true;
    settings = {
      default-timeout = 5000;
      border-radius = 8;
      anchor = "top-right";
      background-color = "${palette.base}dd";
    };
  };
}
