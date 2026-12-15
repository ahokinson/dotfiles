/**
  Enable the Nix CLI and flakes and allow unfree packages on all systems.
*/
_: {
  nix.settings.experimental-features = [
    "nix-command"
    "flakes"
  ];
  nixpkgs.config.allowUnfree = true;
}
