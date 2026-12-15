/**
  Install Mitos for handing sessions between coding agents. It requires no
  per-user configuration.
*/
{ pkgs, ... }:
{
  home.packages = [ pkgs.mitos ];
}
