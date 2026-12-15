/**
  Install Hex and register its application bundle as a login item during
  activation.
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
  home.packages = [ pkgs.anomalyco-hex ];

  home.activation.hexLoginItem = loginItem { name = "Hex"; };
}
