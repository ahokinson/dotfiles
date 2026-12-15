/**
  Include the Twitch CLI only on personal machines.
*/
{
  pkgs,
  lib,
  forWork,
  ...
}:
with pkgs;
lib.optionals (!forWork) [ twitch-cli ]
