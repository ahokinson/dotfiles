/**
  Publish the hostname through Avahi and resolve `.local` names. Workstations
  use this for printer discovery and appliances for SSH.
*/
_: {
  services.avahi = {
    enable = true;
    nssmdns4 = true;
    openFirewall = true;
  };
}
