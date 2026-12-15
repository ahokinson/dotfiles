/**
  Install the pinned Pharos package from the first-party overlay.
*/
{ pkgs, ... }:
{
  home.packages = [ pkgs.pharos ];
}
