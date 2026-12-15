/**
  Enable Hex through its Home Manager module and start it at login.
*/
_: {
  programs.hex = {
    enable = true;
    autostart = true;
  };
}
