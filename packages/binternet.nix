{
  fetchFromGitHub,
  nix-update-script,
  stdenv,
  lib,
}:

stdenv.mkDerivation {
  pname = "binternet";
  version = "0-unstable-2026-11-27";

  src = fetchFromGitHub {
    owner = "Ahwxorg";
    repo = "Binternet";
    rev = "df0fb2adba0de24f9e1961613733e54a1e26f9e2";
    hash = "sha256-iLKhhpDJ/vmPufEGzNcP2UY1a+iwokPuomN0m6Q8Xfw=";
  };

  installPhase = ''
    mkdir $out
    cp -r * $out
  '';

  passthru.updateScript = nix-update-script {
    extraArgs = [ "--version=branch" ];
  };

  meta = {
    description = "A custom Pinterest frontend, made in PHP";
    homepage = "https://github.com/unazikx/binternet-nix";
    license = lib.licenses.gpl3Only;
  };
}
