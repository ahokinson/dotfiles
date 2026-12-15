/**
  Configure Busy NAS with a local workspace under `~/Local/Developer` and
  remote snapshots on `pi-nas.home.arpa`. Keep the workspace off the network
  mount.
*/
{
  config,
  username,
  pkgs,
  inputs,
  ...
}:
let
  configPath =
    if pkgs.stdenv.hostPlatform.isDarwin then
      "Library/Application Support/dev.busy-nas.busy-nas/config.toml"
    else
      ".config/busy-nas/config.toml";
in
{
  home.packages = [ inputs.busy-nas.packages.${pkgs.stdenv.hostPlatform.system}.default ];

  home.file."${configPath}".text = ''
    # Local, temporary worktrees. This must be a local directory, not the NAS mount.
    workspace_root = "${config.home.homeDirectory}/Local/Developer"
    snapshot_retention = 20

    [nas]
    host = "pi-nas.home.arpa"
    user = "${username}"
    root = "/srv/developer"
  '';
}
