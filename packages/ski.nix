{
  stdenv,
  fetchurl,
  autoPatchelfHook,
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
  p7zip,
  shared-mime-info,
  wayland,
  xdg-utils,
  lib,
}:

let
  wrapper = {
    libs = [
      libGL
      wayland
      libxkbcommon
      libx11
      libxcursor
      libxi
      libxrandr
      fontconfig
    ];

    tools = [
      xdg-utils
      fontconfig
      gnutar
      p7zip
      ffmpeg-headless
    ];

    program =
      # bash
      ''
        wrapProgram $out/bin/ski \
          --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath wrapper.libs} \
          --prefix PATH : ${lib.makeBinPath wrapper.tools} \
          --suffix XDG_DATA_DIRS : ${shared-mime-info}/share
      '';
  };
in

stdenv.mkDerivation (_final: {
  pname = "ski";
  version = "0.7.1";

  src = fetchurl {
    url = "https://github.com/ilyamiro/Ski/releases/download/v${_final.version}/ski-${_final.version}-x86_64-linux.tar.gz";
    sha256 = "sha256-US0XTqSeUcf7rHmzFbOpiz1Z7EGuGNN6/kAu4NJpXHs=";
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

    ${wrapper.program}

    runHook postInstall
  '';

  meta = {
    description = "A small, fast, keyboard-friendly file manager";
    homepage = "https://github.com/ilyamiro/Ski";
    license = lib.licenses.mit;
    mainProgram = "ski";
  };
})
