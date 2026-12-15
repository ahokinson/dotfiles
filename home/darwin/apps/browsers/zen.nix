/**
  Force-install iCloud Passwords in Zen. At activation, restore the Home
  Manager backup of `profiles.ini` only if the original is missing.
*/
{
  pkgs,
  config,
  lib,
  selfPath,
  ...
}:
let
  activation = import (selfPath "home/common/apps/browsers/zen/activation.nix") {
    inherit pkgs config;
  };
in
{
  programs.zen-browser.policies.ExtensionSettings."password-manager-firefox-extension@apple.com" = {
    install_url = "https://addons.mozilla.org/firefox/downloads/latest/icloud-passwords/latest.xpi";
    installation_mode = "force_installed";
  };

  home.activation.restoreZenProfilesIni = lib.hm.dag.entryAfter [ "writeBoundary" ] ''
    for zenConfigDir in ${lib.escapeShellArgs activation.configDirs}; do
      profilesIni="$zenConfigDir/profiles.ini"
      backup="$zenConfigDir/profiles.ini.hm-backup"
      if [[ -e "$backup" && ! -e "$profilesIni" ]]; then
        run cp "$backup" "$profilesIni"
      fi
    done
  '';
}
