/**
  Serve the external SSD as the `Developer` Samba share on a Raspberry Pi 4.
  Follow the README's Pi bootstrap procedure and provision the Samba password
  separately.

  # Deployment

  Copy the checkout to the Pi and run `sudo nixos-rebuild switch --flake
  .#pi-nas` locally. Only the external drive uses disko.

  Set the share password with `smbpasswd -a anders`. The mounted filesystem
  must also grant the user write access, so tmpfiles restores ownership at
  boot.
*/
{
  inputs,
  selfPath,
  username,
  ...
}:
{
  networking.hostName = "pi-nas";

  imports = [
    inputs.disko.nixosModules.disko
    (selfPath "hosts/nixos/raspberry-pi/pi-nas/disko-config.nix")
    (selfPath "hosts/nixos/raspberry-pi/common.nix")
  ];

  systemd.tmpfiles.rules = [ "d /srv/developer 0755 ${username} users -" ];

  services.samba = {
    enable = true;
    openFirewall = true;
    settings = {
      global = {
        "workgroup" = "WORKGROUP";
        "server string" = "pi-nas";
        "server role" = "standalone server";
        "server min protocol" = "SMB2_10";
        "map to guest" = "never";
      };
      "Developer" = {
        path = "/srv/developer";
        browseable = "yes";
        writable = "yes";
        "valid users" = username;
        "vfs objects" = "fruit streams_xattr";
        "fruit:metadata" = "stream";
      };
    };
  };

}
