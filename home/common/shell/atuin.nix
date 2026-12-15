/**
  Bind Ctrl-R in Zsh to Atuin history search while retaining Zsh's own history
  files.
*/
{ pkgs, ... }:
{
  programs.atuin = {
    enable = true;
    enableZshIntegration = true;
    package = pkgs.atuin.overrideAttrs { doCheck = false; };
  };
}
