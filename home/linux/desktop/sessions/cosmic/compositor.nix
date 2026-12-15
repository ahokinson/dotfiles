/**
  Configure the touchpad for two-finger scrolling and click gestures, with
  tap-to-click and natural scrolling disabled.
*/
_:
let
  inherit (import ./ron.nix) ronOptional ronEnum;
in
{
  wayland.desktopManager.cosmic.compositor.input_touchpad = {
    click_method = ronOptional (ronEnum "Clickfinger");

    tap_config = ronOptional {
      enabled = false;
      drag = false;
      drag_lock = false;
      button_map = ronOptional (ronEnum "LeftMiddleRight");
    };

    scroll_config = ronOptional {
      method = ronOptional (ronEnum "TwoFinger");
      natural_scroll = ronOptional false;
      scroll_button = ronOptional 2;
      scroll_factor = ronOptional 1.0;
    };
  };
}
