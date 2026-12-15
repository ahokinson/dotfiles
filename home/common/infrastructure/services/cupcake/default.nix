/**
  Initialize Cupcake's global Claude policies and create a local project stub
  for Cerberus if it is missing.
*/
{ pkgs, lib, ... }:
{
  home.packages = [ pkgs.cupcake ];

  home.activation.cupcakeGlobalInit = lib.hm.dag.entryAfter [ "writeBoundary" ] ''
    run ${pkgs.cupcake}/bin/cupcake init --global --harness claude
  '';

  home.activation.cupcakeStubInit = lib.hm.dag.entryAfter [ "writeBoundary" ] ''
    cupcakeStub="''${XDG_DATA_HOME:-$HOME/.local/share}/cupcake-stub"
    if [[ ! -d "$cupcakeStub/.cupcake/policies/claude" ]]; then
      run ${pkgs.coreutils}/bin/mkdir -p "$cupcakeStub"
      ( cd "$cupcakeStub" && run ${pkgs.cupcake}/bin/cupcake init --harness claude )
    fi
  '';
}
