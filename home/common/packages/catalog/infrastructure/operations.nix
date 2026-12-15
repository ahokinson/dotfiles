/**
  Include operational CLIs and local runtimes. Installing Ollama here does not
  enable its system service.
*/
{ pkgs, ... }:
with pkgs;
[
  ollama
  psyche
  reliquary
  sqld
  yq-go
]
