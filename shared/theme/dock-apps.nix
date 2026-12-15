/**
  Return application metadata keyed by app name. The Darwin Dock and COSMIC
  panel pin selected entries; the Linux icon theme uses the entire set.

  Entries are ordered by key. Set `pinned` to opt in and provide `darwinApp`
  to include an app on macOS. Linux uses `linuxDesktopId` and `linuxIconName`,
  with `asahiLinuxDesktopId` for ARM alternatives and `extraLinuxIconNames`
  for aliases. Set `vendoredIcon` to resolve `simpleIcon` under
  `home/common/assets`.
*/
{
  baobab = {
    linuxDesktopId = "org.gnome.baobab.desktop";
    linuxIconName = "org.gnome.baobab";
    simpleIcon = "baobab";
    vendoredIcon = true;
    hue = "flamingo";
  };
  brlcad = {
    linuxDesktopId = "archer.desktop";
    linuxIconName = "brlcad";
    simpleIcon = "brlcad";
    vendoredIcon = true;
    hue = "pink";
  };
  chromium = {
    darwinApp = "Chromium.app";
    linuxDesktopId = "chromium-browser.desktop";
    linuxIconName = "chromium";
    simpleIcon = "googlechrome";
    hue = "sky";
  };
  ghostty = {
    darwinApp = "Ghostty.app";
    linuxDesktopId = "com.mitchellh.ghostty.desktop";
    linuxIconName = "com.mitchellh.ghostty";
    simpleIcon = "ghostty";
    hue = "mauve";
    pinned = true;
  };
  libation = {
    darwinApp = "Libation.app";
    linuxDesktopId = "Libation.desktop";
    linuxIconName = "libation";
    simpleIcon = "libation";
    vendoredIcon = true;
    hue = "maroon";
  };
  mpv = {
    darwinApp = "mpv.app";
    linuxDesktopId = "mpv.desktop";
    linuxIconName = "mpv";
    simpleIcon = "mpv";
    hue = "sapphire";
  };
  obs = {
    linuxDesktopId = "com.obsproject.Studio.desktop";
    linuxIconName = "com.obsproject.Studio";
    simpleIcon = "obsstudio";
    hue = "red";
  };
  orcaslicer = {
    linuxDesktopId = "com.orcaslicer.OrcaSlicer.desktop";
    linuxIconName = "OrcaSlicer";
    simpleIcon = "orca-slicer";
    vendoredIcon = true;
    hue = "teal";
  };
  protonvpn = {
    linuxDesktopId = "proton.vpn.app.gtk.desktop";
    linuxIconName = "proton-vpn-logo";
    simpleIcon = "protonvpn";
    hue = "lavender";
  };
  signal = {
    darwinApp = "Signal.app";
    linuxDesktopId = "signal.desktop";
    linuxIconName = "signal-desktop";
    simpleIcon = "signal";
    hue = "blue";
  };
  slack = {
    darwinApp = "Slack.app";
    linuxDesktopId = "slack.desktop";
    linuxIconName = "slack";
    asahiLinuxDesktopId = "slacky.desktop";
    extraLinuxIconNames = [ "slacky" ];
    simpleIcon = "slack";
    vendoredIcon = true;
    hue = "green";
  };
  vesktop = {
    darwinApp = "Vesktop.app";
    linuxDesktopId = "vesktop.desktop";
    linuxIconName = "vesktop";
    simpleIcon = "discord";
    hue = "lavender";
  };
  zathura = {
    linuxDesktopId = "org.pwmt.zathura.desktop";
    linuxIconName = "org.pwmt.zathura";
    simpleIcon = "zathura";
    vendoredIcon = true;
    hue = "yellow";
  };
  zen = {
    darwinApp = "Zen Browser (Beta).app";
    linuxDesktopId = "zen-beta.desktop";
    linuxIconName = "zen-browser";
    simpleIcon = "zenbrowser";
    hue = "peach";
    pinned = true;
  };
}
