/**
  Allow USB devices present at startup and require approval for new devices.
  Workstations need local access to authorize newly attached hardware.
*/
_: {
  services.usbguard = {
    enable = true;
    presentDevicePolicy = "allow";
  };
}
