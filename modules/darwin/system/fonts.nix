/**
  Install the shared font collection for all macOS users.
*/
{ pkgs, selfPath, ... }:
let
  sharedFonts = import (selfPath "shared/theme/fonts.nix") { inherit pkgs; };
in
{
  fonts.packages = sharedFonts.packages;
}
