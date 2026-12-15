/**
  Install Chromium with Widevine on Linux. The macOS module supplies its own
  binary; both operating systems apply the shared managed policy.
*/
{ pkgs, lib, ... }:
{
  programs.chromium = lib.mkIf (!pkgs.stdenv.hostPlatform.isDarwin) {
    enable = true;
    package = pkgs.chromium.override { enableWideVine = true; };
  };
}
