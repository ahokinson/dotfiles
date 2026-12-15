/**
  Set the primary user for macOS defaults, the Nix build group ID, weekly
  garbage collection and the nix-darwin compatibility version.

  The build group ID must match the existing Determinate Nix installation. A
  mismatch stops activation.
*/
{ username, selfPath, ... }: {
  imports = [ (selfPath "modules/shared/nix/settings.nix") ];

  nixpkgs.hostPlatform = "aarch64-darwin";

  system.primaryUser = username;

  nix.gc = {
    automatic = true;
    interval = [
      {
        Weekday = 0;
        Hour = 3;
        Minute = 15;
      }
    ];
    options = "--delete-older-than 14d";
  };

  ids.gids.nixbld = 350;

  system.stateVersion = 4;
}
