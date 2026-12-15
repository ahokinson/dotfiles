/**
  Create the primary Zsh account with network administration and wheel
  membership. The system assigns its numeric UID.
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
    isNormalUser = true;
    description = "Anders";
    shell = pkgs.zsh;
    extraGroups = [
      "networkmanager"
      "wheel"
    ];
  };
}
