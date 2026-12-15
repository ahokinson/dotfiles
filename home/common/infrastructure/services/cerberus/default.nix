/**
  Install Cerberus rules and Cupcake policies. Activation registers the policy
  source while keeping its sync directory writable.

  Empty rules cause guarded calls to be denied. Use the packaged rules
  directly and link the policies recursively so source synchronization can
  still create files.
*/
{ pkgs, lib, ... }:
let
  cupcakeStore =
    if pkgs.stdenv.hostPlatform.isDarwin then
      "Library/Application Support/cupcake"
    else
      ".config/cupcake";
in
{
  home.packages = [ pkgs.cerberus ];

  home.file.".config/cerberus/rules".source = "${pkgs.cerberus}/share/cerberus/rules";

  home.file."${cupcakeStore}/policies/claude/custom/cerberus" = {
    source = "${pkgs.cerberus}/share/cerberus/policies/cupcake";
    recursive = true;
  };

  home.activation.cerberusPolicySource = lib.hm.dag.entryAfter [ "writeBoundary" ] ''
    if ! ${pkgs.cerberus}/bin/cerberus source list 2>/dev/null \
        | ${pkgs.gnugrep}/bin/grep -q '^personal[[:space:]]'; then
      # cerberus shells out to git, which activation's PATH lacks.
      PATH="${pkgs.git}/bin:$PATH" \
        run ${pkgs.cerberus}/bin/cerberus source add \
          personal https://github.com/ahokinson/cupcake.git || \
        warnEcho "cerberus: registering the 'personal' policy source failed"
    fi
  '';
}
