{
  alsa-lib,
  autoPatchelfHook,
  dbus,
  fetchurl,
  glib,
  glib-networking,
  gtk3,
  libglvnd,
  libsoup_3,
  libx11,
  libxcursor,
  libxi,
  libxkbcommon,
  libxrandr,
  nix-update-script,
  openssl,
  stdenv,
  wayland,
  webkitgtk_4_1,
  wrapGAppsHook3,
  lib,
}:

stdenv.mkDerivation (_final: {
  pname = "rustcord";
  version = "0.4.43";

  src = fetchurl {
    url = "https://github.com/VRonGitHub/RustCord/releases/download/v${_final.version}/RustCord-${_final.version}-linux-x86_64.tar.gz";
    hash = "sha256-8mP/XdbBCFc5pSU0Gb+39oRGPjT2yj1H9+FnMId9Crg=";
  };

  nativeBuildInputs = [
    autoPatchelfHook
    wrapGAppsHook3
  ];

  buildInputs = [
    alsa-lib
    dbus
    glib
    glib-networking
    gtk3
    libsoup_3
    openssl
    stdenv.cc.cc.lib
    webkitgtk_4_1
  ];

  runtimeDependencies = [
    libglvnd
    libx11
    libxcursor
    libxi
    libxkbcommon
    libxrandr
    wayland
  ];

  installPhase = ''
    install -Dm755 rustcord $out/bin/rustcord
    install -Dm444 rustcord.desktop -t $out/share/applications

    # cp -r $src/usr/share/icons $out/share
  '';

  preFixup = ''
    gappsWrapperArgs+=(--suffix LD_LIBRARY_PATH : /run/opengl-driver/lib)
  '';

  passthru.updateScript = nix-update-script { };

  meta = {
    description = "Lightweight native Discord client written in Rust (unofficial)";
    homepage = "https://github.com/VRonGitHub/RustCord";
    license = {
      shortName = "polyform-noncommercial-1.0.0";
      fullName = "PolyForm Noncommercial License 1.0.0";
      url = "https://polyformproject.org/licenses/noncommercial/1.0.0/";
      free = false;
    };
    mainProgram = "rustcord";
  };
})
