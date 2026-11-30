{
  fetchFromGitea,
  lua,
  nix-update-script,
  pkg-config,
  stdenv,
  lib,
}:

stdenv.mkDerivation (_final: {
  pname = "fetchit";
  version = "0-unstable-2026-08-12";

  src = fetchFromGitea {
    domain = "codeberg.org";
    owner = "nzuum";
    repo = "fetchit";
    rev = "da3f5cf58fb2807cf3ae2f2cf4cd65c18e685bd7";
    hash = "sha256-gT+zfJjFxgZcXlCR3crD4QuZlrb5Z9psvdUtAYUTHEo=";
  };

  nativeBuildInputs = [
    pkg-config
    lua
  ];

  installFlags = [
    "PREFIX=$(out)"
  ];

  passthru.updateScript = nix-update-script {
    extraArgs = [ "--version=branch" ];
  };

  meta = {
    description = "Simple system fetcher";
    homepage = "https://codeberg.org/nzuum/fetchit";
    license = lib.licenses.bsd3ClauseTso;
  };
})
