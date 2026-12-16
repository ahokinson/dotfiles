/**
  Integrate the common and macOS user profiles with Zen.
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
    (selfPath "modules/shared/nix/home-manager.nix")
  ];

  home-manager = {
    users.${username}.imports = [
      inputs.zen-browser.homeModules.beta
      (selfPath "home/common")
      (selfPath "home/darwin")
    ];
  };
}
