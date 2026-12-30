{
  fetchFromGitHub,
  nix-update-script,
  stdenv,
  lib,
}:

stdenv.mkDerivation {
  pname = "binternet";
  version = "0-unstable-2026-12-27";

  src = fetchFromGitHub {
    owner = "Ahwxorg";
    repo = "Binternet";
    rev = "c345d150827a82f22ce34cf91a48a0efe9854e0b";
    hash = "sha256-1+OYRhbTXE+fYtY1g8KntBq2+VX1X0ZJWgA/H5MR+1c=";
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
