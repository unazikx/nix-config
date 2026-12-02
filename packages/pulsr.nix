{
  fetchFromGitHub,
  nix-update-script,
  rustPlatform,
  lib,
}:

rustPlatform.buildRustPackage (_final: {
  pname = "pulsr";
  version = "0.1.3";

  src = fetchFromGitHub {
    owner = "1337raspberry";
    repo = "pulsr";
    tag = "v${_final.version}";
    hash = "sha256-Qy70g0uMpfhwkosMfjcBGIyWLs73Id0W20UVI8/kN7k=";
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
