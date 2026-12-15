/**
  Use eza for Zsh listing aliases with Git status, automatic icons and a tree
  view.
*/
_: {
  programs.eza = {
    enable = true;
    enableZshIntegration = true;
    git = true;
    icons = "auto";
  };

  programs.zsh.shellAliases = {
    ls = "eza";
    ll = "eza -l";
    la = "eza -la";
    lt = "eza --tree";
  };
}
