/**
  Disable network wake on battery during macOS activation. Import only on
  laptops.
*/
_: {
  system.activationScripts.postActivation.text = ''
    # Disable wake-on-network on battery.
    /usr/bin/pmset -b womp 0
  '';
}
