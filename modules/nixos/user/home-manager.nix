/**
  Configure the workstation user and a separate COSMIC greeter profile.
  Changes to the greeter's theme or wallpaper trigger a daemon restart.

  The greeter runs as its own account and only imports the COSMIC wallpaper
  and theme. It reads preferences at startup rather than tracking live
  changes.
*/
{
  config,
  inputs,
  selfPath,
  username,
  ...
}:
{
  imports = [
    inputs.home-manager.nixosModules.home-manager
    (selfPath "modules/shared/nix/home-manager.nix")
  ];

  home-manager = {
    users.${username}.imports = [
      (selfPath "home/common")
      (selfPath "home/linux")
      inputs.cosmic-manager.homeManagerModules.cosmic-manager
      inputs.hex.homeManagerModules.default
      inputs.zen-browser.homeModules.beta
    ];
    users.cosmic-greeter = {
      imports = [
        (selfPath "home/linux/desktop/sessions/cosmic/wallpaper.nix")
        (selfPath "home/linux/desktop/sessions/cosmic/theme.nix")
        inputs.cosmic-manager.homeManagerModules.cosmic-manager
      ];
      wayland.desktopManager.cosmic.enable = true;
      home.username = "cosmic-greeter";
      home.homeDirectory = "/var/lib/cosmic-greeter";
      home.stateVersion = "26.05";
    };
  };

  systemd.services.cosmic-greeter-daemon.restartTriggers = [
    config.home-manager.users.cosmic-greeter.home.activationPackage
  ];
}
