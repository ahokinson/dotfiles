/**
  Integrate the common and macOS user profiles with Zen and mac-app-util so
  Nix applications appear in Finder and the Dock.
*/
{
  inputs,
  selfPath,
  username,
  ...
}:
{
  imports = [
    inputs.home-manager.darwinModules.home-manager
    inputs.mac-app-util.darwinModules.default
    (selfPath "modules/shared/nix/home-manager.nix")
  ];

  home-manager = {
    sharedModules = [ inputs.mac-app-util.homeManagerModules.default ];
    users.${username}.imports = [
      inputs.zen-browser.homeModules.beta
      (selfPath "home/common")
      (selfPath "home/darwin")
    ];
  };
}
