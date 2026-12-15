/**
  Provide interactive shell tools for search, text processing, benchmarking
  and process inspection.
*/
{ pkgs, ... }:
with pkgs;
[
  fish
  fzf
  hyperfine
  jq
  killall
  moreutils
  procs
  pv
  ripgrep
  sd
]
