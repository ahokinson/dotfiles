/**
  Project the outer system configuration into the `hostFacts` argument
  passed to Home Manager. `isApple` identifies Asahi Linux, not macOS.

  # Inputs

  `osConfig`

  : Evaluated NixOS or nix-darwin configuration. Missing options and a
    missing configuration both select the personal, unscaled defaults.

  # Type

  ```
  { osConfig ? null } -> { isApple :: Bool, forWork :: Bool, displayScale :: String }
  ```

  # Examples

  ```nix
  let facts = import ./lib/host-facts.nix; in
  facts { osConfig.local.display.scale = "1.58"; }
  # => { isApple = false; forWork = false; displayScale = "1.58"; }
  ```
*/
{
  osConfig ? null,
}:
{
  isApple = osConfig.hardware.asahi.enable or false;

  forWork = osConfig.local.host.forWork or false;

  displayScale = osConfig.local.display.scale or "1";
}
