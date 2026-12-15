/**
  Import Catppuccin once and select the shared Mocha flavor, mauve accent and
  cross-platform application themes.

  Import this module only once: the upstream source options must be unique.
  Each platform opts applications in individually; bat and Delta share a
  separate local theme.
*/
{ inputs, ... }:
{
  imports = [ inputs.catppuccin.homeModules.catppuccin ];

  catppuccin = {
    enable = true;
    flavor = "mocha";
    accent = "mauve";

    delta.enable = false;
    bat.enable = false;
    atuin.enable = true;
    eza.enable = true;
    ghostty.enable = true;
    mpv.enable = true;
    tmux.enable = true;
    yazi.enable = true;

    zsh-syntax-highlighting.enable = true;
  };
}
