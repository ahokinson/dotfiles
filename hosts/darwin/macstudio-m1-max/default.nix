/**
  Personal M1 Max Mac Studio. Start the user's Podman machine at boot and
  enable accessibility preferences and yabai.

  # Deployment

  `sudo darwin-rebuild switch --flake ~/.dotfiles#macstudio-m1-max`
*/
{ selfPath, ... }: {
  networking.hostName = "macstudio-m1-max";

  imports = [
    (selfPath "profiles/darwin/workstation.nix")
    (selfPath "modules/darwin/desktop/universalaccess.nix")
    (selfPath "modules/darwin/services/podman-machine-boot.nix")
    (selfPath "modules/darwin/services/yabai.nix")
  ];
}
