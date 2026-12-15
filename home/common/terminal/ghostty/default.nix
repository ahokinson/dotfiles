/**
  Enable Ghostty and Zsh integration. The package and terminal settings are
  selected separately; the shared theme module supplies Catppuccin.
*/
{
  imports = [
    ./package.nix
    ./settings.nix
  ];

  programs.ghostty = {
    enable = true;
    enableZshIntegration = true;
  };
}
