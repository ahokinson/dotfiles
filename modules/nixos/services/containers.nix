/**
  Run Podman natively with Docker-compatible commands and socket access.
  Enable DNS on the default container network.
*/
_: {
  virtualisation.podman = {
    enable = true;
    dockerCompat = true;
    dockerSocket.enable = true;
    defaultNetwork.settings.dns_enabled = true;
  };
}
