/**
  Enable Zsh completion and shared, deduplicated history. Oh My Zsh loads the
  highlighting and suggestion plugins separately.
*/
_: {
  programs.zsh = {
    enable = true;
    enableCompletion = true;
    autosuggestion.enable = false;
    syntaxHighlighting.enable = false;

    history = {
      path = "$HOME/.cache/zsh/history";
      size = 50000;
      save = 50000;
      share = true;
      ignoreAllDups = true;
      ignoreSpace = true;
      expireDuplicatesFirst = true;
    };

    shellAliases = {
      vim = "nvim";
    };

    envExtra = ''
      export PATH="$HOME/.local/bin:$PATH"
      export XDG_CONFIG_HOME="$HOME/.config"
    '';
  };
}
