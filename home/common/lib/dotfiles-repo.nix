/**
  Return the live checkout path for `nh` as a string, outside the Nix store.

  # Inputs

  `config`

  : Home Manager configuration with `home.homeDirectory` set.

  # Type

  ```
  { config :: AttrSet } -> String
  ```

  # Examples

  ```nix
  import ./home/common/lib/dotfiles-repo.nix { config.home.homeDirectory = "/home/me"; }
  # => "/home/me/.dotfiles"
  ```
*/
{ config }: "${config.home.homeDirectory}/.dotfiles"
