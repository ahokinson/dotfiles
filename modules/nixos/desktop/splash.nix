/**
  Build a Plymouth theme with a white Nix snowflake and a thin progress bar on
  black. `local.splash.panelHeightPx` determines the logo size.

  Plymouth resolves the theme by directory and file basename. Keep both
  aligned with `boot.plymouth.theme` and include the spinner password assets
  even on unencrypted systems: missing images cause a text fallback.

  The greeter manages the handoff so the final splash frame stays visible
  until the graphical session is ready.
*/
{
  config,
  lib,
  pkgs,
  ...
}:
let
  plymouth = config.boot.plymouth.package;

  logoFraction = 180.0 / 1504.0;
  logoSize = builtins.floor (config.local.splash.panelHeightPx * logoFraction + 0.5);

  logo =
    pkgs.runCommand "nix-snowflake-${toString logoSize}.png" { nativeBuildInputs = [ pkgs.librsvg ]; }
      ''
        rsvg-convert \
          --width=${toString logoSize} \
          --height=${toString logoSize} \
          --output=$out \
          ${pkgs.nixos-icons}/share/icons/hicolor/scalable/apps/nix-snowflake-white.svg
      '';

  widgetImages = [
    "bullet.png"
    "capslock.png"
    "entry.png"
    "keyboard.png"
    "keymap-render.png"
    "lock.png"
  ];

  themeConfig = pkgs.writeText "nix.plymouth" ''
    [Plymouth Theme]
    Name=nix
    Description=Nix snowflake on black
    ModuleName=two-step

    [two-step]
    ImageDir=@imagedir@
    Font=DejaVu Sans 12
    TitleFont=DejaVu Sans 30
    Transition=none
    TransitionDuration=0.0
    BackgroundStartColor=0x000000
    BackgroundEndColor=0x000000
    WatermarkHorizontalAlignment=.5
    WatermarkVerticalAlignment=.42
    ProgressBarHorizontalAlignment=.5
    ProgressBarVerticalAlignment=.63
    ProgressBarWidth=300
    ProgressBarHeight=6
    ProgressBarBackgroundColor=0x333333
    ProgressBarForegroundColor=0xffffff

    [boot-up]
    UseAnimation=false
    UseEndAnimation=false
    UseProgressBar=true
    SuppressMessages=true

    [shutdown]
    UseAnimation=false
    UseEndAnimation=false
    UseProgressBar=false
    SuppressMessages=true

    [reboot]
    UseAnimation=false
    UseEndAnimation=false
    UseProgressBar=false
    SuppressMessages=true
  '';

  theme = pkgs.runCommand "plymouth-theme-nix" { } ''
    dir=$out/share/plymouth/themes/nix

    # two-step loads the password entry first and discards the whole view if
    # any of its images is missing, dropping to the text splash. Carried even
    # though nothing here asks for a passphrase.
    for image in ${lib.concatStringsSep " " widgetImages}; do
      install -Dm444 ${plymouth}/share/plymouth/themes/spinner/"$image" "$dir/$image"
    done

    # watermark.png, not header-image.png: header-image is positioned against
    # the animation slot, which is off here.
    install -Dm444 ${logo} "$dir/watermark.png"

    # No animation-*.png or throbber-*.png; UseAnimation=false says the same.
    substitute ${themeConfig} "$dir/nix.plymouth" --replace-fail @imagedir@ "$dir"
  '';
in
{
  options.local.splash.panelHeightPx = lib.mkOption {
    type = lib.types.ints.positive;
    default = 1504;
    example = 1890;
    description = ''
      Vertical resolution, in pixels, of the display plymouth draws on. The
      Nix mark is sized as a fixed fraction of it. Defaults to
      framework13-amd-ryzen's 2256x1504 panel.
    '';
  };

  config = {
    boot.plymouth = {
      enable = true;
      theme = "nix";
      themePackages = [ theme ];
      inherit logo;
    };

    boot.kernelParams = [
      "quiet"
      "rd.systemd.show_status=false"
      "rd.udev.log_level=3"
      "udev.log_priority=3"
      "vt.global_cursor_default=0"
      "boot.shell_on_fail"
    ];

    boot.consoleLogLevel = 0;

    services.greetd.greeterManagesPlymouth = true;

    systemd.services.plymouth-quit = {
      after = [ "greetd.service" ];
      serviceConfig.ExecStart = [
        ""
        "-${plymouth}/bin/plymouth quit --retain-splash"
      ];
    };

    systemd.services.plymouth-quit-wait.after = [ "greetd.service" ];
  };
}
