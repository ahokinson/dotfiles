/**
  Manage the Codex model, reasoning effort and TUI theme at activation while
  preserving workspace trust decisions in the writable TOML file.
*/
{
  pkgs,
  lib,
  hostFacts,
  ...
}:
let
  inherit (hostFacts) forWork;
  modelSettings = {
    personal = {
      model = "gpt-5.6-terra";
      effort = "xhigh";
    };
    work = {
      model = "gpt-5.6-terra";
      effort = "xhigh";
    };
  };
  inherit (if forWork then modelSettings.work else modelSettings.personal) model effort;

  codexConfig = pkgs.writeShellScript "codex-config" ''
    codexConfig="$HOME/.codex/config.toml"
    mkdir -p "$(dirname "$codexConfig")"
    [[ -f "$codexConfig" ]] || : > "$codexConfig"

    ${pkgs.gawk}/bin/awk '
      BEGIN { before_section = 1 }
      /^\[/ && before_section {
        if (!seen_model) print "model = \"${model}\""
        if (!seen_effort) print "model_reasoning_effort = \"${effort}\""
        before_section = 0
      }
      /^\[tui\]/ { print; in_tui=1; seen_tui=1; next }
      /^\[/ {
        if (in_tui && !seen_theme) print "theme = \"catppuccin-mocha\""
        in_tui=0; print; next
      }
      before_section && /^model[ \t]*=/ { print "model = \"${model}\""; seen_model=1; next }
      before_section && /^model_reasoning_effort[ \t]*=/ { print "model_reasoning_effort = \"${effort}\""; seen_effort=1; next }
      in_tui && /^theme[ \t]*=/ { print "theme = \"catppuccin-mocha\""; seen_theme=1; next }
      { print }
      END {
        if (before_section) {
          if (!seen_model) print "model = \"${model}\""
          if (!seen_effort) print "model_reasoning_effort = \"${effort}\""
        }
        if (in_tui && !seen_theme) print "theme = \"catppuccin-mocha\""
        if (!seen_tui) { print ""; print "[tui]"; print "theme = \"catppuccin-mocha\"" }
      }
    ' "$codexConfig" > "$codexConfig.hm-tmp" && mv "$codexConfig.hm-tmp" "$codexConfig"
  '';
in
{
  home.packages = [ pkgs.codex ];

  home.activation.codexConfig = lib.hm.dag.entryAfter [ "writeBoundary" ] ''
    run ${codexConfig}
  '';
}
