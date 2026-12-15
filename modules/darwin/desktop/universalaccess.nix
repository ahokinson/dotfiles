/**
  Reduce motion on personal Macs. The activating terminal needs Full Disk
  Access and the preferences domain must be writable.
*/
{
  system.defaults.universalaccess = {
    reduceMotion = true;
    reduceTransparency = false;
    mouseDriverCursorSize = 1.0;
    closeViewScrollWheelToggle = false;
    closeViewZoomFollowsFocus = false;
  };
}
