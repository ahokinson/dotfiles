/**
  Suppress COSMIC dock tooltips. Drop the patch when the app list offers a
  setting to disable them; the build checks all four upstream call sites.

  The patch sets the tooltip helper's popup flag without changing the widget.
  Recheck that flag's semantics when updating libcosmic.
*/
{ prev }:
{
  cosmic-applets = prev.cosmic-applets.overrideAttrs (old: {
    postPatch = (old.postPatch or "") + ''
      sites=$(grep -c 'self\.popup\.is_some(),' cosmic-app-list/src/app.rs)
      if [ "$sites" != 4 ]; then
        echo "cosmic-applets overlay: expected 4 tooltip call sites, found $sites" >&2
        exit 1
      fi
      substituteInPlace cosmic-app-list/src/app.rs \
        --replace-fail 'self.popup.is_some(),' 'true,'
    '';
  });
}
