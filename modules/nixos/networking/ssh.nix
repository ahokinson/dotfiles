/**
  Allow key-based SSH for non-root users. Provision `authorized_keys` outside
  the flake before relying on remote administration.
*/
_: {
  services.openssh = {
    enable = true;
    settings = {
      PasswordAuthentication = false;
      KbdInteractiveAuthentication = false;
      PermitRootLogin = "no";
    };
  };
}
