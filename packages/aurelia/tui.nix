{
  rustPlatform,
  fetchFromGitHub,
  openssl,
  pkg-config,
  lib,
}:

rustPlatform.buildRustPackage (_final: {
  pname = "aurelia-tui";
  version = "0.2.0";

  src = fetchFromGitHub {
    owner = "Drackrath";
    repo = "Aurelia-TUI";
    rev = "v${_final.version}";
    hash = "sha256-rm+KyoC54stOSiV/gXIv6RdJM28Hv2CnoQwDzkVJ5l8=";
  };

  cargoHash = "sha256-AP2gtAT4ju7Cq01ge2eC4eRTRWuqL76a4iX1D4O6WOg=";

  nativeBuildInputs = [ pkg-config ];

  buildInputs = [
    openssl
  ];

  meta = {
    description = "Steam TUI Implementation of Aurelia CLI";
    homepage = "https://github.com/Drackrath/Aurelia-TUI";
    license = lib.licenses.gpl3;
    mainProgram = "aurelia-tui";
  };
})
