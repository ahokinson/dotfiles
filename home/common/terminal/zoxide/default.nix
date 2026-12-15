/**
  Integrate zoxide with Zsh's `cd`: prefer literal paths and fall back to
  frequently visited directories.
*/
_: {
  programs.zoxide = {
    enable = true;
    enableZshIntegration = true;
    options = [
      "--cmd"
      "cd"
    ];
  };
}
