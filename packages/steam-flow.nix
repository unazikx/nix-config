{
  fetchFromGitHub,
  nix-update-script,
  rustPlatform,
  lib,
}:

rustPlatform.buildRustPackage (_final: {
  pname = "steam-flow";
  version = "0-unstable-2026-10-23";

  src = fetchFromGitHub {
    owner = "weter11";
    repo = "SteamFlow";
    rev = "488170b15f2415936ff3529d578a2d0c0d4837ba";
    hash = "sha256-SYeFskh+fbbMhRRLe4Lmse8I//0FDWHTU9OYY+147X0=";
  };

  cargoLock.lockFile = "${_final.src}/Cargo.lock";

  passthru.updateScript = nix-update-script {
    extraArgs = [ "--version=branch" ];
  };

  meta = {
    description = "TUI Steam launcher";
    homepage = "https://github.com/vanyapoker/steam-tui";
    license = lib.licenses.mit;
    mainProgram = "steam-tui";
  };
})
