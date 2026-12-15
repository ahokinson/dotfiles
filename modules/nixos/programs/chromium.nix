/**
  Install the shared managed policy as Chromium JSON on NixOS. The user module
  selects the browser package.
*/
{ selfPath, ... }:
{
  programs.chromium = {
    enable = true;
    extraOpts = import (selfPath "shared/browsers/chromium-policy.nix");
  };
}
