/**
  Build the user's package list from the shared catalog and enable fontconfig
  on Linux. macOS installs the shared fonts system-wide.
*/
{
  pkgs,
  lib,
  selfPath,
  hostFacts,
  ...
}:
let
  sharedFonts = import (selfPath "shared/theme/fonts.nix") { inherit pkgs; };
  isDarwin = pkgs.stdenv.hostPlatform.isDarwin;
  inherit (hostFacts) forWork;
  catalog = import ./catalog {
    inherit
      pkgs
      lib
      isDarwin
      forWork
      sharedFonts
      ;
  };
in
{
  home.packages = catalog;

  fonts.fontconfig.enable = lib.mkIf (!isDarwin) true;
}
