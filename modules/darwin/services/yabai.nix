/**
  Run yabai with floating windows by default and optional tiling per space.
  Requires Accessibility permission; Home Manager supplies the skhd bindings.

  The scripting addition stays disabled: it requires changes to SIP and can
  cause Dock restart loops after a rebuild (nix-darwin issue 750).
*/
{
  services.yabai = {
    enable = true;
    enableScriptingAddition = false;

    config = {
      layout = "float";
      window_placement = "second_child";
      window_opacity = "off";
      window_shadow = "on";
      mouse_follows_focus = "off";
      focus_follows_mouse = "off";
      top_padding = 12;
      bottom_padding = 12;
      left_padding = 12;
      right_padding = 12;
      window_gap = 12;
    };

    extraConfig = ''
      yabai -m rule --add app="^System Settings$" manage=off
      yabai -m rule --add app="^System Preferences$" manage=off
      yabai -m rule --add app="^Software Update$" manage=off
      yabai -m rule --add app="^Calculator$" manage=off
      yabai -m rule --add app="^Finder$" manage=off
      yabai -m rule --add title="^(Preferences|Settings)$" manage=off
    '';
  };
}
