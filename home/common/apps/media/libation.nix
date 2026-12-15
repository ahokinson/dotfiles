/**
  Install Libation and seed the Mocha theme in the default library at
  activation. Preserve an existing theme file.
*/
{
  pkgs,
  lib,
  selfPath,
  ...
}:
let
  palette = import (selfPath "shared/theme/palette.nix");

  opaque = hex: "#FF" + builtins.substring 1 6 hex;
  tint = alphaHex: hex: "#" + alphaHex + builtins.substring 1 6 hex;

  fluentColors = {
    Accent = opaque palette.mauve;
    AltHigh = opaque palette.crust;
    AltLow = opaque palette.surface2;
    AltMedium = opaque palette.surface0;
    AltMediumHigh = opaque palette.mantle;
    AltMediumLow = opaque palette.surface1;
    BaseHigh = opaque palette.text;
    BaseLow = opaque palette.overlay0;
    BaseMedium = opaque palette.subtext0;
    BaseMediumHigh = opaque palette.subtext1;
    BaseMediumLow = opaque palette.overlay1;
    ChromeAltLow = opaque palette.surface0;
    ChromeBlackHigh = opaque palette.crust;
    ChromeBlackLow = tint "33" palette.crust;
    ChromeBlackMedium = opaque palette.base;
    ChromeBlackMediumLow = opaque palette.mantle;
    ChromeDisabledHigh = opaque palette.overlay0;
    ChromeDisabledLow = opaque palette.surface1;
    ChromeGray = opaque palette.overlay0;
    ChromeHigh = opaque palette.overlay1;
    ChromeLow = opaque palette.surface0;
    ChromeMedium = opaque palette.surface2;
    ChromeMediumLow = opaque palette.surface1;
    ErrorText = opaque palette.red;
    ListLow = opaque palette.surface0;
    ListMedium = opaque palette.surface1;
    RegionColor = opaque palette.base;
  };

  libationColors = {
    SeriesEntryGridBackgroundBrush = tint "4D" palette.surface2;
    ProcessQueueBookFailedBrush = tint "4D" palette.red;
    ProcessQueueBookCompletedBrush = tint "4D" palette.green;
    ProcessQueueBookCancelledBrush = tint "4D" palette.yellow;
    HyperlinkNew = opaque palette.blue;
    HyperlinkVisited = opaque palette.mauve;
    CancelRed = opaque palette.maroon;
    IconFill = opaque palette.text;
  };

  themeJson = pkgs.writeText "libation-chardonnay-theme.json" (
    builtins.toJSON {
      ThemeColors = {
        Dark = fluentColors // libationColors;
        Light = { };
      };
    }
  );
in
{
  home.packages = [ pkgs.libation ];

  home.activation.seedLibationTheme = lib.hm.dag.entryAfter [ "writeBoundary" ] ''
    themeFile="$HOME/.local/share/Libation/ChardonnayTheme.json"
    if [ ! -e "$themeFile" ]; then
      run mkdir -p "$(dirname "$themeFile")"
      run install -m644 ${themeJson} "$themeFile"
    fi
  '';
}
