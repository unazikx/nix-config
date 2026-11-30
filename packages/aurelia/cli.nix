{
  rustPlatform,
  fetchFromGitHub,
  bzip2,
  cmake,
  perl,
  pkg-config,
  xz,
  zstd,
  lib,
}:

rustPlatform.buildRustPackage (_final: {
  pname = "aurelia";
  version = "0.4.0";

  src = fetchFromGitHub {
    owner = "Drackrath";
    repo = "Aurelia";
    tag = "v${_final.version}";
    hash = "sha256-foIHeitm6EuQh/4z6KqlntS8Um0SfHdQ0s6S2XaXm34=";
  };

  cargoHash = "sha256-qlHF1Qvi99/xkFqmM88nKkQuDWkjcj7NVeuk0Cnc8+M=";

  nativeBuildInputs = [
    cmake
    perl
    pkg-config
    rustPlatform.bindgenHook
  ];

  buildInputs = [
    bzip2
    xz
    zstd
  ];

  meta = {
    description = "Aurelia CLI Steam launcher";
    homepage = "https://github.com/Drackrath/Aurelia";
    license = lib.licenses.gpl3;
    mainProgram = "aurelia";
  };
})
