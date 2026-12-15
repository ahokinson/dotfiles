/**
  Enable the application firewall in stealth mode, allow signed applications
  and disable Remote Login.
*/
_: {
  networking.applicationFirewall = {
    enable = true;
    blockAllIncoming = false;
    allowSigned = true;
    allowSignedApp = true;
    enableStealthMode = true;
  };

  services.openssh.enable = false;
}
