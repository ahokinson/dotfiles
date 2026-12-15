/**
  Run a headless appliance with mDNS, Podman and passwordless wheel sudo.
  Administration uses SSH without a graphical session or Home Manager.

  # Requirements

  Supply boot and filesystem settings in the board module. Provision an
  authorized key for the administrator before the first activation.
*/
{ selfPath, ... }:
{
  imports = [
    ./base.nix
    (selfPath "modules/nixos/networking/mdns.nix")
    (selfPath "modules/nixos/services/containers.nix")
  ];

  security.sudo.wheelNeedsPassword = false;
}
