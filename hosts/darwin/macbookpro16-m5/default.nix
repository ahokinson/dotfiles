/**
  Managed 16-inch M5 MacBook Pro. Use the work profile and skip MDM-controlled
  accessibility preferences. Provision `/etc/nix/ca-bundle.pem` for Nix.

  # Deployment

  `sudo darwin-rebuild switch --flake ~/.dotfiles#macbookpro16-m5`
*/
{ selfPath, ... }: {
  networking.hostName = "macbookpro16-m5";
  local.host.forWork = true;

  nix.settings.ssl-cert-file = "/etc/nix/ca-bundle.pem";

  imports = [
    (selfPath "profiles/darwin/workstation.nix")
    (selfPath "modules/darwin/desktop/laptop-wake.nix")
    (selfPath "modules/darwin/services/yabai.nix")
  ];
}
