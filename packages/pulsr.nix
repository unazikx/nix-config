{
  fetchFromGitHub,
  nix-update-script,
  rustPlatform,
  lib,
}:

rustPlatform.buildRustPackage (_final: {
  pname = "pulsr";
  version = "0.1.4";

  src = fetchFromGitHub {
    owner = "1337raspberry";
    repo = "pulsr";
    tag = "v${_final.version}";
    hash = "sha256-zw062g5sl1/H/uqyQ5QORQlU/nvq9OrbKurAf7QTKGI=";
  };

  cargoLock.lockFile = "${_final.src}/Cargo.lock";

  passthru.updateScript = nix-update-script { };

  meta = {
    description = "TUI Steam launcher";
    homepage = "https://github.com/vanyapoker/steam-tui";
    license = lib.licenses.mit;
    mainProgram = "steam-tui";
  };
})
