{
  fetchFromGitHub,
  nix-update-script,
  stdenv,
  lib,
}:

stdenv.mkDerivation (_final: {
  pname = "protonhax";
  version = "1.0.5";

  src = fetchFromGitHub {
    owner = "jcnils";
    repo = "protonhax";
    tag = _final.version;
    hash = "sha256-5G4MCWuaF/adSc9kpW/4oDWFFRpviTKMXYAuT2sFf9w=";
  };

  installPhase = ''
    install -Dm755 protonhax $out/bin/protonhax
  '';

  passthru.updateScript = nix-update-script { };

  allowSubstitutes = false;
  preferLocalBuild = true;

  meta = {
    description = "Allows to launch other app in Proton";
    homepage = "https://github.com/jcnils/protonhax";
    license = lib.licenses.bsd3ClauseTso;
    mainProgram = "protonhax";
  };
})
