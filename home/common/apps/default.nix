{ lib, hostFacts, ... }:
{
  imports = [
    ./browsers/chromium
    ./browsers/zen
    ./desktop/lifesaver.nix
    ./media/mpv.nix
    ./media/yt-dlp
  ]
  ++ lib.optionals (!hostFacts.forWork) [
    ./media/libation.nix
    ./messaging/vesktop.nix
  ];
}
