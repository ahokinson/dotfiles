/**
  Enable Yazi and the Zsh `y` function, which changes to the selected
  directory on exit.
*/
_: {
  programs.yazi = {
    enable = true;
    enableZshIntegration = true;
  };
}
