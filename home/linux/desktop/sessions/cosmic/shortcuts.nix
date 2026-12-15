/**
  Extend COSMIC's default shortcuts with application launchers and desktop
  actions.

  Ctrl-Shift-3 captures the full screen and Ctrl-Shift-4 opens the picker.
  Super-Shift with those numbers remains available for moving windows between
  workspaces.
*/
_:
let
  inherit (import ./ron.nix) ronEnum ronRaw;
in
{
  wayland.desktopManager.cosmic.shortcuts = [
    {
      key = "Super+N";
      action = ronEnum "Minimize";
    }
    {
      key = "Ctrl+Shift+3";
      action = ronRaw ''Spawn("cosmic-screenshot --interactive=false")'';
    }
    {
      key = "Ctrl+Shift+4";
      action = ronRaw ''Spawn("cosmic-screenshot")'';
    }
    {
      key = "Super+Ctrl+G";
      action = ronRaw ''Spawn("lifesaver")'';
    }
  ];
}
