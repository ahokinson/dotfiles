/**
  Start the Mac Studio's Podman VM at boot through a launchd daemon. Home
  Manager provisions the VM under the primary user's account.
*/
{
  pkgs,
  config,
  username,
  ...
}:
let
  homeDir = config.users.users.${username}.home;
in
{
  launchd.daemons.podman-machine-boot = {
    serviceConfig = {
      ProgramArguments = [
        "${pkgs.writeShellScript "podman-machine-boot" ''
          export PATH="${
            pkgs.lib.makeBinPath [
              pkgs.podman
              pkgs.openssh
            ]
          }:$PATH"
          if [[ "$(podman machine inspect podman-machine-default --format '{{.State}}' 2>/dev/null)" != "running" ]]; then
            podman machine start
          fi
        ''}"
      ];
      UserName = username;
      EnvironmentVariables.HOME = homeDir;
      RunAtLoad = true;
      StartInterval = 300;
      StandardOutPath = "${homeDir}/Library/Logs/podman-machine-boot.log";
      StandardErrorPath = "${homeDir}/Library/Logs/podman-machine-boot.log";
    };
  };

  system.activationScripts.postActivation.text = ''
    /usr/libexec/ApplicationFirewall/socketfilterfw --add ${pkgs.gvproxy}/bin/gvproxy || true
    /usr/libexec/ApplicationFirewall/socketfilterfw --unblockapp ${pkgs.gvproxy}/bin/gvproxy || true
  '';
}
