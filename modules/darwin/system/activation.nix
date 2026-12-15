/**
  Attempt to disable Touch ID, Screen Sharing and Remote Management at
  activation. Managed settings may prevent these changes without aborting the
  switch.
*/
_: {
  system.activationScripts.extraActivation.text = ''
    # Touch ID off for unlock and sudo: no compelled-unlock protection.
    /usr/bin/bioutil -w -s -f 0 -u 0 || true

    launchctl bootout system /System/Library/LaunchDaemons/com.apple.screensharing.plist || true

    /System/Library/CoreServices/RemoteManagement/ARDAgent.app/Contents/Resources/kickstart -deactivate -stop || true
  '';
}
