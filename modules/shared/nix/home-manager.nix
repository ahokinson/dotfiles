/**
  Connect Home Manager to the system package set and primary account. Pass
  `inputs`, `selfPath`, `username` and `hostFacts` to user modules and back up
  conflicting files with the `hm-backup` suffix.
*/
{
  config,
  inputs,
  selfPath,
  username,
  ...
}:
{
  home-manager = {
    extraSpecialArgs = {
      inherit inputs selfPath username;
      hostFacts = import (selfPath "lib/host-facts.nix") { osConfig = config; };
    };
    useGlobalPkgs = true;
    useUserPackages = true;
    backupFileExtension = "hm-backup";
    users.${username} = {
      home.username = username;
      home.homeDirectory = config.users.users.${username}.home;
      home.stateVersion = "26.05";
    };
  };
}
