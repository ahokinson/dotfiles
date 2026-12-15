/**
  Provide tools for inspecting, comparing and monitoring Nix builds and
  closures.
*/
{ pkgs, ... }:
with pkgs;
[
  nix-diff
  nix-melt
  nix-output-monitor
  nix-tree
  nurl
  nvd
]
