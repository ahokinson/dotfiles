/**
  Include connection monitoring, HTTP clients, VPN and file transfer
  utilities.
*/
{ pkgs, ... }:
with pkgs;
[
  bandwhich
  httpie
  inetutils
  nmap
  proton-vpn
  rsync
]
