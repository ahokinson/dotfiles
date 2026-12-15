/**
  Point `nh` at the live dotfiles checkout and schedule cleanup of user
  profile generations.
*/
{ config, selfPath, ... }: {
  programs.nh = {
    enable = true;

    flake = import (selfPath "home/common/lib/dotfiles-repo.nix") { inherit config; };

    clean = {
      enable = true;
      extraArgs = "--keep 5 --keep-since 14d";
    };
  };
}
