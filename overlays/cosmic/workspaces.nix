/**
  Make the Workspaces overview honor the selected icon theme. Remove this
  patch when upstream passes the active theme to its icon lookup.

  Without an explicit theme, the workspace lookup falls back to hicolor even
  when the panel already displays the custom icons.
*/
{ prev }:
{
  cosmic-workspaces-epoch = prev.cosmic-workspaces-epoch.overrideAttrs (old: {
    postPatch = (old.postPatch or "") + ''
      sites=$(grep -c 'freedesktop_icons::lookup(de.icon().unwrap_or(&de.appid))' src/desktop_info.rs)
      if [ "$sites" != 1 ]; then
        echo "cosmic-workspaces-epoch overlay: expected 1 icon lookup site, found $sites" >&2
        exit 1
      fi
      substituteInPlace src/desktop_info.rs \
        --replace-fail \
          'freedesktop_icons::lookup(de.icon().unwrap_or(&de.appid))' \
          'freedesktop_icons::lookup(de.icon().unwrap_or(&de.appid)).with_theme("WhiteSur-dark-catppuccin")'
    '';
  });
}
