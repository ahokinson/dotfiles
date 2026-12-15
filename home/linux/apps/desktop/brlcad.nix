/**
  Package a themed BRL-CAD launcher and desktop entry so Archer appears in the
  application grid.

  The nixpkgs build omits upstream desktop assets. The local launcher supplies
  those assets and applies the theme to the Tcl/Tk interface.
*/
{
  pkgs,
  lib,
  selfPath,
  ...
}:
let
  palette = import (selfPath "shared/theme/palette.nix");

  archerrc = ''
    set mBackgroundColor "${palette.base}"
    set mFBBackgroundColor "${palette.base}"
    set mGridColor "${palette.surface1}"
    set mGroundPlaneMajorColor "${palette.overlay0}"
    set mGroundPlaneMinorColor "${palette.surface1}"
    set mPrimitiveLabelColor "${palette.yellow}"
    set mScaleColor "${palette.text}"
    set mViewingParamsColor "${palette.subtext1}"
    set mMeasuringStickColor "${palette.green}"
    set mRayColorOdd "${palette.mauve}"
    set mRayColorEven "${palette.pink}"
    set mRayColorVoid "${palette.crust}"
    set mRtWizardEdgeColor "${palette.lavender}"
    set mRtWizardNonEdgeColor "${palette.surface2}"
  '';

  archerXresources = pkgs.writeText "archer.xresources" ''
    Archer*background: ${palette.base}
    Archer*foreground: ${palette.text}
    Archer*activeBackground: ${palette.surface1}
    Archer*activeForeground: ${palette.text}
    Archer*selectBackground: ${palette.surface2}
    Archer*selectForeground: ${palette.text}
    Archer*selectColor: ${palette.yellow}
    Archer*insertBackground: ${palette.text}
    Archer*troughColor: ${palette.mantle}
    Archer*highlightBackground: ${palette.base}
    Archer*highlightColor: ${palette.surface2}
    Archer*disabledForeground: ${palette.overlay0}
    Archer*Entry.background: ${palette.crust}
    Archer*Text.background: ${palette.crust}
    Archer*Listbox.background: ${palette.crust}
    Archer*Menu.background: ${palette.base}
    Archer*Menu.foreground: ${palette.text}
    Archer*Menu.activeBackground: ${palette.surface1}
    Archer*Menubutton.background: ${palette.base}
    Archer*Button.background: ${palette.surface0}
    Archer*Scrollbar.background: ${palette.surface0}
    Archer*Scrollbar.troughColor: ${palette.mantle}
  '';

  ttkThemeOverrides = ''
    ::ttk::style configure . -background "${palette.base}" -foreground "${palette.text}" -fieldbackground "${palette.crust}"
    ::ttk::style configure TLabel -background "${palette.base}" -foreground "${palette.text}"
    ::ttk::style configure TFrame -background "${palette.base}"
    ::ttk::style configure TButton -background "${palette.surface0}" -foreground "${palette.text}"
    ::ttk::style configure TCheckbutton -background "${palette.base}" -foreground "${palette.text}"
    ::ttk::style configure TRadiobutton -background "${palette.base}" -foreground "${palette.text}"
    ::ttk::style configure TEntry -fieldbackground "${palette.crust}" -foreground "${palette.text}"
    ::ttk::style configure TCombobox -fieldbackground "${palette.crust}" -foreground "${palette.text}"
    ::ttk::style configure TNotebook -background "${palette.base}"
    ::ttk::style configure TNotebook.Tab -background "${palette.surface0}" -foreground "${palette.text}"
    ::ttk::style map TNotebook.Tab -background [list selected "${palette.base}"]
    ::ttk::style configure Treeview -background "${palette.crust}" -fieldbackground "${palette.crust}" -foreground "${palette.text}"
    ::ttk::style configure Treeview.Heading -background "${palette.base}" -foreground "${palette.text}"
    ::ttk::style map Treeview -background [list selected "${palette.surface2}"] -foreground [list selected "${palette.text}"]
    ::ttk::style configure TScrollbar -background "${palette.surface0}" -troughcolor "${palette.mantle}" -arrowcolor "${palette.text}"
    ::ttk::style configure Vertical.TScrollbar -background "${palette.surface0}" -troughcolor "${palette.mantle}" -arrowcolor "${palette.text}"
    ::ttk::style configure Horizontal.TScrollbar -background "${palette.surface0}" -troughcolor "${palette.mantle}" -arrowcolor "${palette.text}"

    option add *Menu.background "${palette.base}" widgetDefault
    option add *Menu.foreground "${palette.text}" widgetDefault
    option add *Menu.activeBackground "${palette.surface1}" widgetDefault
    option add *Menu.activeForeground "${palette.text}" widgetDefault
    option add *Menu.selectColor "${palette.yellow}" widgetDefault
    option add *Menu.disabledForeground "${palette.overlay0}" widgetDefault
  '';

  brlcadThemed = pkgs.symlinkJoin {
    name = "brlcad-themed-${pkgs.brlcad.version}";
    paths = [ pkgs.brlcad ];
    nativeBuildInputs = [ pkgs.makeWrapper ];
    postBuild = ''
      rm "$out/share/tclscripts/archer/init/archer_launch.tcl"
      substitute \
        "${pkgs.brlcad}/share/tclscripts/archer/init/archer_launch.tcl" \
        "$out/share/tclscripts/archer/init/archer_launch.tcl" \
        --replace-fail \
          '::ttk::style theme use clam' \
          '::ttk::style theme use clam
      ${ttkThemeOverrides}'

      # ArcherCore.tcl builds the Command-tab text widget with
      # -textbackground $SystemWindow (already dark via the ttk fix above),
      # then immediately force-overrides it right back to literal "white" -
      # an explicit `configure` call always wins over both ttk styles and
      # the X resource database, so this is the one spot neither of those
      # mechanisms could ever reach. -result_color black is the same
      # problem one option over: it colors a command's output text, and
      # black-on-black is invisible once the background is actually dark.
      rm "$out/share/tclscripts/archer/ArcherCore.tcl"
      substitute \
        "${pkgs.brlcad}/share/tclscripts/archer/ArcherCore.tcl" \
        "$out/share/tclscripts/archer/ArcherCore.tcl" \
        --replace-fail \
          '-result_color black' \
          '-result_color "${palette.text}"' \
        --replace-fail \
          '$itk_component(cmd) component text configure -background white' \
          '$itk_component(cmd) component text configure -background "${palette.crust}" -foreground "${palette.text}" -insertbackground "${palette.text}"'

      # Same "reset to white" pattern in the attribute-groups panel's two
      # list widgets (highlight/select state restores literal white instead
      # of whatever the list's real background is).
      rm "$out/share/tclscripts/archer/AttrGroupsDisplayUtility.tcl"
      substitute \
        "${pkgs.brlcad}/share/tclscripts/archer/AttrGroupsDisplayUtility.tcl" \
        "$out/share/tclscripts/archer/AttrGroupsDisplayUtility.tcl" \
        --replace-fail \
          '$itk_component(alist) itemconfigure $i -background white' \
          '$itk_component(alist) itemconfigure $i -background "${palette.crust}"' \
        --replace-fail \
          '$itk_component(glist) itemconfigure $i -background white' \
          '$itk_component(glist) itemconfigure $i -background "${palette.crust}"'

      # cadwidgets::Ged::get_rgb_color (used for mBackgroundColor/
      # mFBBackgroundColor, and separately for the axes colors this repo
      # deliberately leaves alone) is a closed switch over nine named
      # colors; anything else - hex included - falls through to its
      # default case and comes back as flat white. Rather than add a tenth
      # hardcoded name, make the default case actually resolve the color
      # via winfo rgb (same mechanism ArcherCore::getRgbColor already uses
      # elsewhere) before giving up.
      rm "$out/share/tclscripts/lib/Ged.tcl"
      substitute \
        "${pkgs.brlcad}/share/tclscripts/lib/Ged.tcl" \
        "$out/share/tclscripts/lib/Ged.tcl" \
        --replace-fail \
          'return "255 255 255"' \
          'if {[catch {winfo rgb . $_color} rgb]} {
      return "255 255 255"
      }
      return [list [expr {[lindex $rgb 0] / 256}] [expr {[lindex $rgb 1] / 256}] [expr {[lindex $rgb 2] / 256}]]'

      wrapProgram "$out/bin/archer" --set BRLCAD_ROOT "$out"
    '';
  };
in
{
  home.packages = [ (lib.lowPrio brlcadThemed) ];

  home.file.".archerrc".text = archerrc;

  xdg.desktopEntries.archer = {
    name = "Archer";
    comment = "Constructive solid geometry (CSG) solid modeling CAD system";
    exec = "archer";
    icon = "brlcad";
    categories = [
      "Graphics"
      "Science"
      "Engineering"
    ];
  };

  systemd.user.services.brlcad-x11-fonts = {
    Unit = {
      Description = "Register legacy X11 core fonts for BRL-CAD's OpenGL display manager";
      PartOf = [ "graphical-session.target" ];
      After = [ "graphical-session.target" ];
    };
    Install.WantedBy = [ "graphical-session.target" ];
    Service = {
      Type = "oneshot";
      ExecStart = [
        "${pkgs.xset}/bin/xset +fp ${pkgs.font-misc-misc}/share/fonts/X11/misc"
        "${pkgs.xset}/bin/xset +fp ${pkgs.font-adobe-75dpi}/share/fonts/X11/75dpi"
        "${pkgs.xset}/bin/xset fp rehash"
      ];
    };
  };

  systemd.user.services.brlcad-x11-theme = {
    Unit = {
      Description = "Merge Catppuccin X resources for Archer's Tk chrome";
      PartOf = [ "graphical-session.target" ];
      After = [ "graphical-session.target" ];
    };
    Install.WantedBy = [ "graphical-session.target" ];
    Service = {
      Type = "oneshot";
      ExecStart = "${pkgs.xrdb}/bin/xrdb -merge ${archerXresources}";
    };
  };
}
