/**
  Install a pinned Chromium application bundle on macOS. The Darwin system
  module writes the managed policy independently.

  The upstream ARM64 snapshot is unsigned and may need manual approval on
  first launch. When updating `chromiumBuild`, refresh the archive hash
  against the corresponding `Mac_Arm` snapshot.
*/
{ pkgs, ... }:
let
  chromiumBuild = "1696981";
  chromiumZip = pkgs.fetchurl {
    url = "https://storage.googleapis.com/chromium-browser-snapshots/Mac_Arm/${chromiumBuild}/chrome-mac.zip";
    hash = "sha256-b9wqnbHQRzGSNsdPFaXusHno9wT/3GusWIKxX9yQKd4=";
  };
  chromiumApp = pkgs.runCommand "chromium-app" { nativeBuildInputs = [ pkgs.unzip ]; } ''
    unzip -q ${chromiumZip}
    mkdir -p $out/Applications
    mv chrome-mac/Chromium.app $out/Applications/Chromium.app
  '';
in
{
  home.packages = [ chromiumApp ];
}
