/**
  Install Slack on x86 Linux and the unofficial Slacky client on Asahi, where
  the official package is unavailable.
*/
{ pkgs, hostFacts, ... }:
let
  inherit (hostFacts) isApple;
in
{
  home.packages = [
    (if isApple then pkgs.slacky else pkgs.slack)
  ];
}
