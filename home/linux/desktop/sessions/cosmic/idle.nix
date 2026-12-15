/**
  Disable automatic screen blanking and suspend on AC and battery so LifeSaver
  stays visible.
*/
_: {
  wayland.desktopManager.cosmic.idle = {
    screen_off_time = {
      __type = "optional";
      value = null;
    };
    suspend_on_ac_time = {
      __type = "optional";
      value = null;
    };
    suspend_on_battery_time = {
      __type = "optional";
      value = null;
    };
  };
}
