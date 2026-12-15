/**
  Enable Vesktop and its Catppuccin theme on personal workstations.
*/
_: {
  catppuccin.vesktop.enable = true;

  programs.vesktop = {
    enable = true;

    settings.customTitleBar = false;

    vencord.settings.frameless = true;
  };
}
