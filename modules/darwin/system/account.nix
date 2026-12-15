/**
  Configure the primary user's home under `/Users` and select the nixpkgs
  build of Zsh as the login shell.
*/
{
  pkgs,
  username,
  selfPath,
  ...
}:
{
  imports = [ (selfPath "modules/shared/nix/shell.nix") ];

  users.users.${username} = {
    name = username;
    home = "/Users/${username}";
    shell = pkgs.zsh;
  };
}
