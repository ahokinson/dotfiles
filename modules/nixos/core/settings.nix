/**
  Set Nix daemon scheduling, build limits, garbage collection and package
  policy for NixOS workstations and appliances.

  Idle scheduling yields to interactive work. The Python ECDSA exception is
  for mitmproxy's dependency on version 0.19.2; revisit it when updating that
  dependency (CVE-2024-23342).
*/
{
  config,
  lib,
  selfPath,
  ...
}:
{
  imports = [ (selfPath "modules/shared/nix/settings.nix") ];

  options.local.nix.buildCores = lib.mkOption {
    type = lib.types.ints.positive;
    default = 8;
    example = 5;
    description = ''
      Default number of cores per build (`nix.settings.cores`). The daemon's
      aggregate systemd CPU quota is 100% times this value, shared across
      concurrent builds. For example, 5 sets a 500% quota.
    '';
  };

  config = {
    programs.command-not-found.enable = false;
    nix.settings.max-jobs = lib.mkDefault 2;
    nix.settings.cores = lib.mkDefault config.local.nix.buildCores;

    systemd.services.nix-daemon.serviceConfig.CPUQuota = lib.mkDefault "${
      toString (config.local.nix.buildCores * 100)
    }%";

    nix.daemonCPUSchedPolicy = "idle";
    nix.gc = {
      automatic = true;
      dates = "weekly";
      options = "--delete-older-than 14d";
    };
    nixpkgs.config.permittedInsecurePackages = [ "python3.14-ecdsa-0.19.2" ];

    documentation.nixos.enable = false;
  };
}
