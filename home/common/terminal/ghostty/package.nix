/**
  Choose the signed Ghostty binary on macOS and the nixpkgs source build on
  Linux.
*/
{ pkgs, ... }:
{
  programs.ghostty.package =
    if pkgs.stdenv.hostPlatform.isDarwin then pkgs.ghostty-bin else pkgs.ghostty;
}
