/**
  Use Fuzzel for application selection and match its icons to the GTK and
  COSMIC desktop theme.
*/
{
  programs.fuzzel.enable = true;

  programs.fuzzel.settings.main.icon-theme = "WhiteSur-dark-catppuccin";
}
