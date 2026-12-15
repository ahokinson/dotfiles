/**
  Write the shared Chromium policy to the primary user's managed preferences
  during activation. Home Manager installs the browser separately.
*/
{
  pkgs,
  selfPath,
  username,
  ...
}:
let
  policy = import (selfPath "shared/browsers/chromium-policy.nix");
  policyPlist = (pkgs.formats.plist { }).generate "org.chromium.Chromium.plist" policy;
  managedPrefsDir = "/Library/Managed Preferences/${username}";
in
{
  system.activationScripts.chromiumPolicy.text = ''
    install -d -m 0755 -o root -g wheel "${managedPrefsDir}"
    install -m 0644 -o root -g wheel "${policyPlist}" "${managedPrefsDir}/org.chromium.Chromium.plist"
  '';
}
