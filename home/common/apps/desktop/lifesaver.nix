/**
  Install the fullscreen visualizer. Each desktop provides its own explicit
  launch shortcut.
*/
{ pkgs, ... }: {
  home.packages = [ pkgs.lifesaver ];
}
