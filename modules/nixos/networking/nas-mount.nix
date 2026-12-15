/**
  Mount the `Developer` share manually with `sudo mount /mnt/developer`.
  Activation creates `~/Developer` as a link to that mount point.

  CIFS prompts interactively on each mount. Verify the local user has UID 1000
  before enabling this module: the account UID is assigned at activation and
  is unavailable when evaluating the mount options.
*/
{ config, username, ... }:
{
  fileSystems."/mnt/developer" = {
    device = "//pi-nas.home.arpa/Developer";
    fsType = "cifs";
    options = [
      "username=${username}"
      "uid=1000"
      "gid=${toString config.users.groups.users.gid}"
      "sec=ntlmssp"
      "noauto"
      "_netdev"
      "X-mount.mkdir"
    ];
  };

  systemd.tmpfiles.rules = [
    "d /mnt 0755 root root -"
    "L+ ${config.users.users.${username}.home}/Developer - - - - /mnt/developer"
  ];
}
