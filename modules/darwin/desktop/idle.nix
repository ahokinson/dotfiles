/**
  Apply `pmset` settings at activation to keep the display, disks and system
  awake on AC and battery power.
*/
_: {
  system.activationScripts.postActivation.text = ''
    # LifeSaver is the deliberate fullscreen idle display. No automatic
    # display, disk, or system sleep may interrupt it, on AC or battery.
    /usr/bin/pmset -a displaysleep 0
    /usr/bin/pmset -a sleep 0
    /usr/bin/pmset -a disksleep 0
  '';
}
