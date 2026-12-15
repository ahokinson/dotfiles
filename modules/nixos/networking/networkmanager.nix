/**
  Enable NetworkManager. Hardware modules select any device-specific Wi-Fi
  backend or power-saving overrides.
*/
_: {
  networking.networkmanager.enable = true;
}
