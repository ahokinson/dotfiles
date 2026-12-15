/**
  Package the upstream Apple Silicon Hex application. Keep the version and
  archive hash aligned with the Hex release selected by the flake.
*/
{ final, lib }:
let
  version = "3.4.0";
in
{
  anomalyco-hex = final.stdenv.mkDerivation {
    pname = "anomalyco-hex";
    inherit version;

    src = final.fetchurl {
      url = "https://github.com/anomalyco/hex/releases/download/v${version}/hex-${version}-macos-arm64.zip";
      hash = "sha256-GrAkLcO7ARyIVokDy/Hp0wMQhnpG9RaDCYU9b4tMplA=";
    };

    nativeBuildInputs = [ final.unzip ];

    unpackPhase = ''
      runHook preUnpack
      unzip -q "$src"
      runHook postUnpack
    '';

    dontFixup = true;

    installPhase = ''
      runHook preInstall
      mkdir -p "$out/Applications" "$out/bin"
      cp -R Hex.app "$out/Applications/"
      ln -s "$out/Applications/Hex.app/Contents/MacOS/hex" "$out/bin/hex"
      runHook postInstall
    '';

    meta = {
      description = "Local voice dictation";
      homepage = "https://github.com/anomalyco/hex";
      license = lib.licenses.mit;
      mainProgram = "hex";
      platforms = [ "aarch64-darwin" ];
    };
  };
}
