/**
  Return build-time SVG helpers for COSMIC and Waybar. `logo { onDark = true;
  }` uses light Asahi linework for the bar. `statusIcon` accepts a WhiteSur
  symbolic icon basename without `.svg`.

  Keep package reads inside derivations so all hosts can evaluate
  off-platform. Empty battery icons have only a red warning color; recoloring
  must allow a missing gray fill.
*/
{
  pkgs,
  selfPath,
  hostFacts,
}:
let
  inherit (pkgs) lib;
  palette = import (selfPath "shared/theme/palette.nix");

  recolor =
    source: replacements:
    let
      flags = lib.mapAttrsToList (
        from: to:
        "--replace-quiet ${
          lib.escapeShellArgs [
            from
            to
          ]
        }"
      ) replacements;
    in
    pkgs.runCommandLocal (baseNameOf source) { } ''
      substitute ${lib.escapeShellArg source} "$out" ${lib.concatStringsSep " " flags}
    '';
in
{
  statusIcon =
    name:
    recolor "${pkgs.whitesur-icon-theme}/share/icons/WhiteSur-dark/status/symbolic/${name}.svg" {
      "#dedede" = palette.text;
    };

  logo =
    { onDark }:
    if hostFacts.isApple then
      recolor (selfPath "home/common/assets/asahi-apple.svg") (
        {
          "#2c2c2c" = palette.crust;
          "#530900" = palette.mantle;
          "#d3506f" = palette.red;
          "#a61200" = palette.maroon;
          "#00a67c" = palette.teal;
          "#edbb60" = palette.yellow;
          "#ffffff" = palette.text;
          "#96caf3" = palette.sapphire;
        }
        // lib.optionalAttrs onDark {
          "#000000" = palette.text;
        }
      )
    else
      recolor "${pkgs.nixos-icons}/share/icons/hicolor/scalable/apps/nix-snowflake.svg" {
        "#699ad7" = palette.sapphire;
        "#7eb1dd" = palette.sapphire;
        "#7ebae4" = palette.sapphire;
        "#415e9a" = palette.blue;
        "#4a6baf" = palette.blue;
        "#5277c3" = palette.blue;
      };
}
