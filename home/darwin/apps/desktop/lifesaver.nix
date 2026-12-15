/**
  Launch skhd as a user agent and bind Command-Option-G to LifeSaver. Grant
  skhd Accessibility permission for global shortcuts.
*/
{ pkgs, config, ... }: {
  home.packages = [ pkgs.skhd ];

  xdg.configFile."skhd/skhdrc".text = ''
    # LifeSaver: explicit fullscreen launcher (Command + Option + G).
    alt + cmd - g : ${pkgs.lifesaver}/bin/lifesaver
  '';

  launchd.agents.lifesaver-hotkey = {
    enable = true;
    config = {
      Label = "com.ahokinson.lifesaver-hotkey";
      ProgramArguments = [
        "${pkgs.skhd}/bin/skhd"
        "-c"
        "${config.xdg.configFile."skhd/skhdrc".source}"
      ];
      RunAtLoad = true;
      KeepAlive = true;
      ProcessType = "Interactive";
    };
  };
}
