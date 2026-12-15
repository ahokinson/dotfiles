/**
  Install the Podman client and Dive on both platforms. Platform modules
  manage the runtime separately.
*/
{ pkgs, ... }:
with pkgs;
[
  dive
  podman
]
