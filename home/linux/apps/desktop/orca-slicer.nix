/**
  Install OrcaSlicer for preparing G-code for the Prusa Mini+.
*/
{ pkgs, ... }:
{
  home.packages = [ pkgs.orca-slicer ];
}
