/**
  Load project environments from Zsh with direnv and cache Nix environments
  through nix-direnv.
*/
_: {
  programs.direnv = {
    enable = true;
    enableZshIntegration = true;
    nix-direnv.enable = true;
  };
}
