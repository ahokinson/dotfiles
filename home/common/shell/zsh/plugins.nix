/**
  Configure Oh My Zsh and expose packaged plugins in the directory layout its
  loader expects.

  The loader looks for a plugin script at the repository root. Use upstream
  sources where the repackaged plugin omits that entrypoint.
*/
{ pkgs, ... }:
let
  zsh-syntax-highlighting-src = pkgs.fetchFromGitHub {
    owner = "zsh-users";
    repo = "zsh-syntax-highlighting";
    rev = "0.8.0";
    hash = "sha256-iJdWopZwHpSyYl5/FQXEW7gl/SrKaYDEtTH9cGP7iPo=";
  };
  zsh-completions-src = pkgs.fetchFromGitHub {
    owner = "zsh-users";
    repo = "zsh-completions";
    rev = "bf2c5393295fe82d74e3b4585baa483722653ab8";
    hash = "sha256-XPNciTSplIrmaB+2XU+Q7WwVPMrCqSU6LjbwWg5BmE8=";
  };
in
{
  programs.zsh.oh-my-zsh = {
    enable = true;
    theme = "powerlevel10k";
    plugins = [
      "git"
      "zsh-autosuggestions"
      "zsh-syntax-highlighting"
      "zsh-completions"
    ];
    custom = "$HOME/.config/zsh/omz-custom";
  };

  xdg.configFile."zsh/omz-custom/themes/powerlevel10k.zsh-theme".source =
    "${pkgs.zsh-powerlevel10k}/share/zsh-powerlevel10k/powerlevel10k.zsh-theme";
  xdg.configFile."zsh/omz-custom/plugins/zsh-autosuggestions".source =
    "${pkgs.zsh-autosuggestions}/share/zsh-autosuggestions";
  xdg.configFile."zsh/omz-custom/plugins/zsh-syntax-highlighting".source = "${
    zsh-syntax-highlighting-src
  }";
  xdg.configFile."zsh/omz-custom/plugins/zsh-completions".source = "${zsh-completions-src}";
}
