{
  stdenv,
  fetchurl,
  autoPatchelfHook,
  openssl,
  lib,
}:

stdenv.mkDerivation (_final: {
  pname = "aurelia-tui";
  version = "0.2.0";

  src = fetchurl {
    url = "https://github.com/Drackrath/Aurelia-TUI/releases/download/v${_final.version}/aurelia_tui_linux_x86_64";
    sha256 = "sha256-MWb/W8Upn6DC3wI97ZtIvVOfmxez4ZSNAUW3CPvpdxQ=";
  };

  dontUnpack = true;

  nativeBuildInputs = [
    autoPatchelfHook
  ];

  buildInputs = [
    openssl
    stdenv.cc.cc.lib
  ];

  installPhase = ''
    runHook preInstall
    install -Dm755 $src $out/bin/aurelia-tui
    runHook postInstall
  '';

  meta = {
    description = "Steam TUI Implementation of Aurelia CLI";
    homepage = "https://github.com/Drackrath/Aurelia-TUI";
    license = lib.licenses.gpl3;
    mainProgram = "aurelia-tui";
  };
})
