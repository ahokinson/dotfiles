/**
  Expose Libation from the upstream release for each supported platform.
  Revisit this package when nixpkgs or upstream provides a suitable
  derivation.

  Update `version` and the per-platform hashes together from the upstream
  Libation releases. The wrappers consume Linux and macOS binaries rather than
  the contributor development shell.
*/
{ final, lib }:
let
  version = "14.1.0";
  system = final.stdenv.hostPlatform.system;

  sources = {
    x86_64-linux = {
      url = "https://github.com/rmcrackan/Libation/releases/download/v${version}/Libation.${version}-linux-chardonnay-amd64.deb";
      hash = "sha256-R2agjyOPc0k2El01jxBZPMN6hD2fzCH+O7iqnZMXJVE=";
    };
    aarch64-linux = {
      url = "https://github.com/rmcrackan/Libation/releases/download/v${version}/Libation.${version}-linux-chardonnay-arm64.deb";
      hash = "sha256-uQXxIha4dOc7IZ9U6QtiVz4JN6XclQRVrOoqPY9yDR4=";
    };
    aarch64-darwin = {
      url = "https://github.com/rmcrackan/Libation/releases/download/v${version}/Libation.${version}-macOS-chardonnay-arm64.dmg";
      hash = "sha256-/N3f8NoceTlRpqw/Lp0jhvIMR+kuB5/wVvhnh1iSSIc=";
    };
  };

  source = sources.${system} or (throw "libation overlay: no release asset known for ${system}");

  src = final.fetchurl { inherit (source) url hash; };

  meta = with lib; {
    description = "Audiobook manager for Audible libraries";
    homepage = "https://github.com/rmcrackan/Libation";
    license = licenses.gpl3Only;
    mainProgram = "Libation";
  };

  linuxRuntimeLibs = with final; [
    (lib.getLib openssl)
    libx11
    libice
    libsm
    libxrandr
    libxi
    libxcursor
    libxext
    glib
    gtk3
    webkitgtk_4_1
  ];

  linux = final.stdenv.mkDerivation {
    pname = "libation";
    inherit version src;

    nativeBuildInputs = with final; [
      dpkg
      autoPatchelfHook
      makeWrapper
    ];

    buildInputs = with final; [
      stdenv.cc.cc.lib
      fontconfig
    ];

    autoPatchelfIgnoreMissingDeps = [ "liblttng-ust.so.0" ];

    unpackPhase = ''
      runHook preUnpack
      dpkg-deb -x "$src" .
      runHook postUnpack
    '';

    installPhase = ''
      runHook preInstall

      mkdir -p "$out/lib"
      cp -r usr/lib/libation "$out/lib/"

      mkdir -p "$out/bin"
      for exe in Libation Hangover LibationCli; do
        makeWrapper "$out/lib/libation/$exe" "$out/bin/$exe" \
          --prefix LD_LIBRARY_PATH : "${final.lib.makeLibraryPath linuxRuntimeLibs}" \
          --set WEBKIT_DISABLE_COMPOSITING_MODE 1 \
          --set DOTNET_SYSTEM_GLOBALIZATION_INVARIANT 1
      done

      install -Dm444 usr/share/applications/Libation.desktop "$out/share/applications/Libation.desktop"
      install -Dm444 usr/share/icons/hicolor/scalable/apps/libation.svg \
        "$out/share/icons/hicolor/scalable/apps/libation.svg"
      substituteInPlace "$out/share/applications/Libation.desktop" \
        --replace-fail "Exec=env WEBKIT_DISABLE_COMPOSITING_MODE=1 libation" "Exec=$out/bin/Libation"

      runHook postInstall
    '';

    meta = meta // {
      platforms = [
        "x86_64-linux"
        "aarch64-linux"
      ];
    };
  };

  darwin = final.stdenv.mkDerivation {
    pname = "libation";
    inherit version src;

    nativeBuildInputs = [ final._7zz ];

    unpackPhase = ''
      runHook preUnpack
      7zz x -bd -y "$src" -ocontainer >/dev/null
      runHook postUnpack
    '';

    installPhase = ''
      runHook preInstall
      mkdir -p "$out/Applications"
      appBundle=$(find container -iname 'Libation.app' -print -quit)
      cp -r "$appBundle" "$out/Applications/"
      # Ad-hoc sign so Gatekeeper accepts a locally-built copy.
      /usr/bin/codesign --force --deep --sign - "$out/Applications/Libation.app"
      runHook postInstall
    '';

    meta = meta // {
      platforms = [ "aarch64-darwin" ];
    };
  };
in
{
  libation = if final.stdenv.hostPlatform.isDarwin then darwin else linux;
}
