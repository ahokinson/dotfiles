/**
  Generate `userChrome.css` and `userContent.css` for the active Zen profile.
  Both expect the `catppuccin` theme directory beside them.
*/
{ pkgs, ... }:
let
  hideToolbarReveal = ''

    #zen-appcontent-navbar-wrapper {
      height: var(--zen-element-separation) !important;
      overflow: clip !important;
    }
  '';
in
{
  userChromeCss = pkgs.writeText "zen-userChrome.css" (
    ''@import "catppuccin/userChrome.css";'' + hideToolbarReveal
  );
  userContentCss = pkgs.writeText "zen-userContent.css" ''@import "catppuccin/userContent.css";'';
}
