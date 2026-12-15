/**
  Personal 14-inch M1 Pro MacBook Pro. Enable laptop wake settings,
  accessibility preferences and yabai. Grant the rebuilding terminal Full Disk
  Access for the accessibility domain.

  # Deployment

  `sudo darwin-rebuild switch --flake ~/.dotfiles#macbookpro14-m1-pro`
*/
{ selfPath, ... }: {
  networking.hostName = "macbookpro14-m1-pro";

  imports = [
    (selfPath "profiles/darwin/workstation.nix")
    (selfPath "modules/darwin/desktop/universalaccess.nix")
    (selfPath "modules/darwin/desktop/laptop-wake.nix")
    (selfPath "modules/darwin/services/yabai.nix")
  ];
}
