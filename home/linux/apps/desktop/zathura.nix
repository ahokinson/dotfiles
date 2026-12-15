/**
  Configure Zathura through Home Manager so the Linux theme can supply its
  colors.
*/
{ pkgs, ... }:
{
  programs.zathura = {
    enable = true;
    package = pkgs.zathuraPkgs.zathuraWrapper.override { useMupdf = false; };
  };
}
