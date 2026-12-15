/**
  Configure a macOS workstation with system preferences, idle settings
  and the primary user's Home Manager environment.

  # Requirements

  Set `networking.hostName` in the host module. Select hardware-specific
  services and any MDM exceptions there as well.
*/
{
  selfPath,
  config,
  lib,
  ...
}:
{
  imports = [
    (selfPath "modules/darwin/system")
    (selfPath "modules/darwin/user/home-manager.nix")
    (selfPath "modules/darwin/desktop/idle.nix")
  ];

  options.local.host.forWork = lib.mkOption {
    type = lib.types.bool;
    default = false;
    example = true;
    description = ''
      Whether this is the managed work Mac. Home Manager uses
      `hostFacts.forWork` to select work applications, Git identity rules
      and the Colima runtime instead of starting a Podman machine.
    '';
  };

  config.networking.computerName = config.networking.hostName;
}
