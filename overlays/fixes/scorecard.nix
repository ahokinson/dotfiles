/**
  Correct Scorecard's non-Linux Go vendor hash. Remove the override when
  nixpkgs fetches the same dependencies successfully on Darwin.
*/
{ final, prev }: {
  scorecard =
    if final.stdenv.hostPlatform.isLinux then
      prev.scorecard
    else
      prev.scorecard.overrideAttrs (old: {
        goModules = old.goModules.overrideAttrs (_: {
          outputHash = "sha256-0KKKZheDNRPLBWtwXgXXG+ixpESO+Gq1FsW83PldiVo=";
        });
      });
}
