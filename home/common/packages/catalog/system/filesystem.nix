/**
  Provide disk inspection, storage testing, file discovery and archive
  utilities.
*/
{ pkgs, ... }:
with pkgs;
[
  duf
  dust
  f3
  fd
  ncdu
  tree
  unzip
]
