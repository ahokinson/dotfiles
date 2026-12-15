/**
  Generate rounded SVG tiles for desktop applications. `mkIcon` accepts a
  name, glyph basename, palette hue and optional glyph directory. Each source
  must contain a single path in a 24 by 24 view box.
*/
{
  inputs,
  pkgs,
  selfPath,
}:
let
  palette = import (selfPath "shared/theme/palette.nix");

  glyphScale = 0.56;
  inset = 24 * (1 - glyphScale) / 2;

  cornerRadius = 5.4;

  glyphColor = palette.base;
in
{
  /**
    Render one desktop entry's icon as an SVG store file.

    # Inputs

    `name`

    : Desktop entry's `Icon` key, also used for the output filename.

    `glyph`, `glyphDir`

    : SVG basename and optional source directory, defaulting to simple-icons.

    `hue`

    : Tile color key in `shared/theme/palette.nix`.

    # Type

    ```
    { name, glyph, hue, glyphDir ? ... } -> Derivation
    ```

    # Examples

    ```nix
    mkIcon { name = "slack"; glyph = "slack"; hue = "blue"; glyphDir = selfPath "home/common/assets"; }
    ```
  */
  mkIcon =
    {
      name,
      glyph,
      hue,
      glyphDir ? "${inputs.simple-icons}/icons",
    }:
    let
      source = "${glyphDir}/${glyph}.svg";
      matched = builtins.match ''.*<path d="([^"]+)".*'' (builtins.readFile source);
      pathData =
        if matched == null then
          throw "icons.nix: no single-path glyph found in ${source}; simple-icons changed shape"
        else
          builtins.head matched;
    in
    pkgs.writeText "${name}.svg" ''
      <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" width="24" height="24">
        <rect width="24" height="24" rx="${toString cornerRadius}" fill="${palette.${hue}}"/>
        <g transform="translate(${toString inset} ${toString inset}) scale(${toString glyphScale})">
          <path d="${pathData}" fill="${glyphColor}"/>
        </g>
      </svg>
    '';
}
