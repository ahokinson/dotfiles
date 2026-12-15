/**
  Install MonitorControl for external display controls and register it as a
  login item during activation.
*/
{
  pkgs,
  lib,
  config,
  selfPath,
  ...
}:
let
  loginItem = import (selfPath "home/darwin/lib/login-item.nix") { inherit lib config; };
in
{
  home.packages = [ pkgs.monitorcontrol ];

  home.activation.monitorcontrolLoginItem = loginItem { name = "MonitorControl"; };
}
