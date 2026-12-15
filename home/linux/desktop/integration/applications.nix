/**
  Hide selected application grid entries with user-level desktop overrides
  while keeping their commands installed.
*/
_: {
  xdg.desktopEntries = {
    btop = {
      name = "btop++";
      exec = "btop";
      noDisplay = true;
    };

    nvim = {
      name = "Neovim wrapper";
      exec = "nvim";
      noDisplay = true;
    };

    yazi = {
      name = "Yazi";
      exec = "yazi";
      noDisplay = true;
    };
  };
}
