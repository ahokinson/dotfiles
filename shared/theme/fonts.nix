/**
  Return font packages, the monospace and general family names, and the
  terminal font size in points. Darwin installs the packages system-wide;
  Linux installs them through Home Manager.
*/
{ pkgs }:
{
  packages = with pkgs; [
    cinzel
    ibm-plex
    inter
    lora
    montserrat
    nerd-fonts.jetbrains-mono
    nerd-fonts.meslo-lg
    source-code-pro
    source-sans
  ];

  monoFamily = "MesloLGS Nerd Font Mono";
  generalFamily = "MesloLGS Nerd Font";

  pointSize = 10;
}
