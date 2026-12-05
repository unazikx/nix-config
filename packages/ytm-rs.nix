{
  alsa-lib,
  autoPatchelfHook,
  cairo,
  dbus,
  fetchurl,
  gdk-pixbuf,
  glib,
  glib-networking,
  gtk3,
  libsoup_3,
  nix-update-script,
  openssl,
  stdenv,
  webkitgtk_4_1,
  wrapGAppsHook3,
  lib,
}:

stdenv.mkDerivation (finalAttrs: {
  pname = "ytm-rs";
  version = "0.4.1";

  src = fetchurl {
    url = "https://github.com/grapedjuice/ytm-rs/releases/download/v${finalAttrs.version}/ytm-rs-portable-${finalAttrs.version}-linux-x86_64.tar.gz";
    hash = "sha256-H50QardMhNIdSaCOn8k1q70ILxRjC5bC61TR6959/N8=";
  };

  nativeBuildInputs = [
    autoPatchelfHook
    wrapGAppsHook3
  ];

  buildInputs = [
    stdenv.cc.cc.lib
    webkitgtk_4_1
    gtk3
    cairo
    gdk-pixbuf
    libsoup_3
    glib
    glib-networking
    openssl
    dbus
    alsa-lib
  ];

  dontConfigure = true;
  dontBuild = true;

  installPhase = ''
    runHook preInstall
    install -Dm755 ytm-rs $out/bin/ytm-rs
    runHook postInstall
  '';

  passthru.updateScript = nix-update-script { };

  meta = {
    description = "Native YouTube Music client";
    homepage = "https://github.com/grapedjuice/ytm-rs";
    license = lib.licenses.gpl3Only;
    mainProgram = "ytm-rs";
    platforms = [
      "x86_64-linux"
      "aarch64-darwin"
    ];
  };
})
