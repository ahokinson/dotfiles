/**
  Run Pi-hole in a Podman container on a Raspberry Pi 4. Follow the README's
  Raspberry Pi bootstrap procedure before the first switch.

  # Deployment

  Copy the checkout to the Pi and run `sudo nixos-rebuild switch --flake
  .#pi-hole` there. A fresh installation does not trust remote closure imports
  from the regular user.

  Podman needs the bind-mount directories before startup. Host networking
  avoids a port 53 conflict with bridge DNS and preserves client IPs.

  Set the administrator password with `podman exec -it pihole pihole
  setpassword`. Maintain local DNS records in the admin UI using the router's
  DHCP reservations.
*/
{ config, selfPath, ... }:
{
  networking.hostName = "pi-hole";

  imports = [ (selfPath "hosts/nixos/raspberry-pi/common.nix") ];

  systemd.tmpfiles.rules = [
    "d /var/lib/pihole/etc-pihole 0755 root root -"
    "d /var/lib/pihole/etc-dnsmasq.d 0755 root root -"
  ];

  virtualisation.oci-containers.backend = "podman";
  virtualisation.oci-containers.containers.pihole = {
    image = "docker.io/pihole/pihole:2026.07.2";
    environment = {
      TZ = config.time.timeZone;
    };
    volumes = [
      "/var/lib/pihole/etc-pihole:/etc/pihole"
      "/var/lib/pihole/etc-dnsmasq.d:/etc/dnsmasq.d"
    ];
    extraOptions = [
      "--cap-add=NET_ADMIN"
      "--network=host"
    ];
  };

  networking.firewall.allowedTCPPorts = [
    53
    80
  ];
  networking.firewall.allowedUDPPorts = [ 53 ];

}
