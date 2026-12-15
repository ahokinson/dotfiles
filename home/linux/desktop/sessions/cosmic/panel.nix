/**
  Define COSMIC's top panel and dock from the shared app registry. Activation
  refreshes the panel after cosmic-manager writes its configuration.

  Keep the full panel schema, including null fields, in sync with
  cosmic-panel. Missing fields can reset the entire layout on a cold start.
  The raw configuration preserves values omitted by cosmic-manager's panel
  serializer, so it also needs its own restart hook.
*/
{
  selfPath,
  lib,
  pkgs,
  hostFacts,
  ...
}:
let
  pinnedApps = builtins.filter (app: app.pinned or false) (
    builtins.attrValues (import (selfPath "shared/theme/dock-apps.nix"))
  );
  stripDesktopSuffix = id: lib.removeSuffix ".desktop" id;

  inherit (hostFacts) isApple;
  desktopIdFor =
    app: if isApple then (app.asahiLinuxDesktopId or app.linuxDesktopId) else app.linuxDesktopId;

  inherit (import ./ron.nix) ronOptional ronEnum;

  sharedPanelEntries = {
    autohide_behavior = {
      wait_time = 1000;
      transition_time = 200;
      handle_size = 4;
      unhide_delay = 200;
    };
    autohover_delay_ms = ronOptional 500;
    background = ronEnum "ThemeDefault";
    keep_style_on_maximize = true;
    keyboard_interactivity = ronEnum "OnDemand";
    layer = ronEnum "Top";

    margin = 0;

    opacity = 0;
    output = ronEnum "All";
    padding_overlap = 0.5;
    size_center = ronOptional null;
    size_wings = ronOptional null;
    spacing = 0;
  };
in
{
  wayland.desktopManager.cosmic.enable = true;

  wayland.desktopManager.cosmic.applets."app-list".settings.favorites = map (
    app: stripDesktopSuffix (desktopIdFor app)
  ) pinnedApps;

  wayland.desktopManager.cosmic.applets."time".settings = {
    military_time = true;
    show_seconds = true;
    format_strftime = "%a %b %d %H:%M:%S";
  };

  wayland.desktopManager.cosmic.applets."panel-button".settings.configs = {
    __type = "map";
    value = [
      {
        key = "Panel";
        value.force_presentation = ronOptional (ronEnum "Icon");
      }
    ];
  };

  wayland.desktopManager.cosmic.configFile = {
    "com.system76.CosmicPanel" = {
      version = 1;
      entries.entries = [
        "Panel"
        "Dock"
      ];
    };

    "com.system76.CosmicPanel.Dock" = {
      version = 1;
      entries = sharedPanelEntries // {
        name = "Dock";
        anchor = ronEnum "Bottom";
        autohide = ronEnum "Always";

        anchor_gap = true;

        plugins_center = ronOptional [
          "com.system76.CosmicAppList"
          "com.system76.CosmicAppletMinimize"
        ];
        plugins_wings = ronOptional null;

        border_radius = 0;
        exclusive_zone = false;
        expand_to_edges = false;
        padding = 4;
        size = ronEnum "L";
      };
    };

    "com.system76.CosmicPanel.Panel" = {
      version = 1;
      entries = sharedPanelEntries // {
        name = "Panel";
        anchor = ronEnum "Top";
        autohide = ronEnum "Never";
        anchor_gap = false;

        plugins_center = ronOptional null;
        plugins_wings = ronOptional {
          __type = "tuple";
          value = [
            [ "com.system76.CosmicPanelAppButton" ]
            [
              "com.system76.CosmicAppletBattery"
              "com.system76.CosmicAppletNetwork"
              "com.system76.CosmicAppletTime"
              "com.system76.CosmicAppletPower"
            ]
          ];
        };

        border_radius = 0;
        exclusive_zone = true;
        expand_to_edges = true;
        padding = 0;
        size = ronEnum "XS";
      };
    };
  };

  home.activation.restartCosmicPanel = lib.hm.dag.entryAfter [ "configureCosmic" ] ''
    run ${lib.getExe pkgs.killall} .cosmic-applets-wrapped || true
    run ${lib.getExe pkgs.killall} .cosmic-panel-wrapped || true
  '';

}
