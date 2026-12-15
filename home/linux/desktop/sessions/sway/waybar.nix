/**
  Configure the Sway status bar with a launcher logo, battery indicators and
  power controls. Generate icons at build time through the desktop SVG
  helpers.

  Battery detection uses the power supply type because Apple Silicon and ACPI
  expose different names. The image script returns a path and tooltip using
  WhiteSur's ten-percent charge intervals.
*/
{
  lib,
  pkgs,
  selfPath,
  hostFacts,
  ...
}:
let
  svg = import (selfPath "home/linux/desktop/icons/svg.nix") { inherit pkgs selfPath hostFacts; };
  logo = svg.logo { onDark = true; };
  inherit (svg) statusIcon;

  powerIcon = statusIcon "system-shutdown-symbolic";

  batteryLevels = [
    0
    10
    20
    30
    40
    50
    60
    70
    80
    90
    100
  ];
  batterySuffixes = [
    ""
    "-charging"
    "-plugged-in"
  ];
  batteryIconKeys = lib.concatMap (
    level: map (suffix: "${toString level}${suffix}") batterySuffixes
  ) batteryLevels;
  batteryIcons = lib.genAttrs batteryIconKeys (key: statusIcon "battery-level-${key}-symbolic");

  batteryIconScript = pkgs.writeShellScript "waybar-battery-icon" ''
    set -euo pipefail

    battery=""
    for dir in /sys/class/power_supply/*/; do
      [[ "$(cat "$dir/type" 2>/dev/null)" == "Battery" ]] || continue
      battery="$dir"
      break
    done
    [[ -n "$battery" ]] || exit 1

    capacity="$(cat "$battery/capacity")"
    status="$(cat "$battery/status")"

    # Nearest 10% bucket, clamped - matches the theme's battery-level-N
    # naming (N = 0, 10, 20 ... 100).
    level=$(( (capacity + 5) / 10 * 10 ))
    (( level > 100 )) && level=100

    # POWER_SUPPLY_STATUS values, per the kernel's power-supply sysfs ABI
    # (Documentation/ABI/testing/sysfs-class-power): Unknown, Charging,
    # Discharging, Not charging, Full.
    case "$status" in
      Charging) suffix=-charging ;;
      Full|"Not charging") suffix=-plugged-in ;;
      *) suffix="" ;;
    esac

    case "$level$suffix" in
    ${lib.concatStringsSep "\n    " (
      lib.mapAttrsToList (key: path: "${key}) echo \"${path}\" ;;") batteryIcons
    )}
    esac

    echo "$capacity%"
  '';
in
{
  catppuccin.waybar.accent = "blue";

  programs.waybar = {
    enable = true;

    systemd.enable = false;

    settings.mainBar = {
      layer = "top";
      height = 32;

      spacing = 0;

      modules-left = [
        "custom/spacer"
        "image#logo"
      ];
      modules-right = [
        "custom/spacer"
        "image#battery"
        "custom/spacer"
        "network"
        "backlight"
        "clock"
        "image#power"
        "custom/spacer"
      ];

      "custom/spacer" = {
        format = " ";
        tooltip = false;
      };

      "image#logo" = {
        path = "${logo}";
        size = 24;
      };

      "image#battery" = {
        exec = "${batteryIconScript}";
        interval = 60;
        size = 16;
      };

      network = {
        format-wifi = "";
        format-ethernet = "";
        format-disconnected = "";
        tooltip-format = "{ifname}: {signalStrength}% via {gwaddr}";
        tooltip-format-ethernet = "{ifname}: connected";
        tooltip-format-disconnected = "Disconnected";
      };

      backlight = {
        format = "{icon}";
        format-icons = [
          "󰃞"
          "󰃟"
          "󰃠"
        ];
        tooltip-format = "{percent}%";
      };

      clock.format = "{:%a %b %d %H:%M:%S}";

      clock.interval = 1;

      "image#power" = {
        path = "${powerIcon}";
        size = 16;
        on-click = "wlogout";
        tooltip = false;
      };
    };

    style = lib.mkAfter ''
      /* text::body's fixed px constant (libcosmic/src/widget/text.rs).
         Context::text() (libcosmic/src/applet/mod.rs) always resolves to
         this at PanelSize::XS, since get_applet_icon_size_with_padding(false)
         (32) <= PanelSize::S's (40) - independent of shared/theme/fonts.nix's
         pointSize, which only feeds GTK apps/Ghostty. */
      * {
        font-family: "MesloLGS Nerd Font";
        font-size: 14px;
        min-height: 0;
        margin: 0;
        padding: 0;
        border: none;
        border-radius: 0;
      }

      window#waybar {
        background-color: transparent;
        color: @text;
      }

      /* AppButton is non-symbolic (forced Icon presentation, panel.nix) -
         cosmic-panel-config's PanelSize::XS.get_applet_shrinkable_padding(false)
         == 8 (major/horizontal-axis padding). */
      #logo {
        padding: 0 8px;
      }

      /* Network/Battery/Power are symbolic; Time (clock) explicitly opts
         into the same symbolic spacing via suggested_padding(true) in
         cosmic-applet-time's window.rs, even though it renders text.
         PanelSize::XS.get_applet_shrinkable_padding(true) == 12. Backlight
         has no COSMIC counterpart to source a value from, so it's matched
         to this group instead since it renders the same way network does. */
      #network,
      #battery,
      #backlight,
      #clock,
      #power {
        padding: 0 12px;
      }

      /* Breathing room around image#logo/image#battery/image#power. Not
         padding/margin on those modules directly: neither ever visibly
         changed anything on them (verified against the actual loaded
         stylesheet, not just a stale build) - image modules don't grow via
         CSS box-model padding the way #network/#clock's text-based modules
         do. custom/spacer sidesteps that: it's a normal custom (text)
         module, which does. */
      #custom-spacer {
        min-width: 12px;
      }

      /* Nerd Font glyph stands in for libcosmic's raster icon here; 16px is
         the closest analog to PanelSize::XS.get_applet_icon_size(true) == 16
         (symbolic icon pixel size). #battery/#power render real SVGs now
         (their own `size` key sets 16px directly, see the Nix side above),
         not glyphs, so they're dropped from this rule; #clock renders text
         (body, 14px, from the `*` rule above), not a glyph either.
         #backlight is a glyph too (no COSMIC counterpart to size against),
         so it gets the same treatment as #network. */
      #network,
      #backlight {
        font-size: 16px;
      }

      /* cosmic-panel-bin's space/layout.rs compacts every non-first applet
         within a wing toward its predecessor by
         get_applet_shrinkable_padding(true) * padding_overlap == 12 * 0.5 ==
         6px (panel.nix's padding_overlap = 0.5). #battery is first in
         modules-right now, so it keeps the full gap; the rest pull left. */
      #network,
      #backlight,
      #clock,
      #power {
        margin-left: -6px;
      }
    '';
  };
}
