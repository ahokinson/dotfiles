/**
  Scan downloads on access and update ClamAV signatures. Limit the watch to
  the user's Downloads directory because scanning blocks file opens.

  Start the daemon with existing signatures instead of making the greeter wait
  for network access. The updater refreshes signatures independently.
*/
{
  config,
  lib,
  username,
  ...
}:
{
  services.clamav = {
    daemon.enable = true;
    updater.enable = true;
    clamonacc.enable = true;

    daemon.settings = {
      OnAccessPrevention = true;
      OnAccessIncludePath = "${config.users.users.${username}.home}/Downloads";
    };
  };

  systemd.services.clamav-daemon.after = lib.mkForce [ ];
}
