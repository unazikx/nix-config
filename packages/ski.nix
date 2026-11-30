{
  autoPatchelfHook,
  fetchurl,
  ffmpeg-headless,
  fontconfig,
  gnutar,
  libGL,
  libx11,
  libxcursor,
  libxi,
  libxkbcommon,
  libxrandr,
  makeWrapper,
  nix-update-script,
  p7zip,
  shared-mime-info,
  stdenv,
  wayland,
  xdg-utils,
  lib,
}:

stdenv.mkDerivation (_final: {
  pname = "ski";
  version = "0.7.3";

  src = fetchurl {
    url = "https://github.com/ilyamiro/Ski/releases/download/v${_final.version}/ski-${_final.version}-x86_64-linux.tar.gz";
    sha256 = "sha256-J+raViqFYOH/2EvThInYUMoG/QFNOWuVq+jKY+0DOgc=";
  };

  sourceRoot = "usr";

  nativeBuildInputs = [
    autoPatchelfHook
    makeWrapper
  ];

  buildInputs = [
    stdenv.cc.cc.lib
  ];

  dontConfigure = true;
  dontBuild = true;

  installPhase = ''
    runHook preInstall

    mkdir -p $out
    cp -r bin share $out/

    for service in $out/share/dbus-1/services/*.service; do
      substituteInPlace $service --replace-fail /usr/bin/ski $out/bin/ski
    done

    wrapProgram $out/bin/ski \
      --prefix LD_LIBRARY_PATH : ${
        lib.makeLibraryPath [
          libGL
          wayland
          libxkbcommon
          libx11
          libxcursor
          libxi
          libxrandr
          fontconfig
        ]
      } \
      --prefix PATH : ${
        lib.makeBinPath [
          xdg-utils
          fontconfig
          gnutar
          p7zip
          ffmpeg-headless
        ]
      } \
      --suffix XDG_DATA_DIRS : ${shared-mime-info}/share

    runHook postInstall
  '';

  passthru.updateScript = nix-update-script { };

  meta = {
    description = "A small, fast, keyboard-friendly file manager";
    homepage = "https://github.com/ilyamiro/Ski";
    license = lib.licenses.mit;
    mainProgram = "ski";
  };
})
