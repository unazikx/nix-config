{
  fetchPypi,
  nix-update-script,
  python3Packages,
  lib,
}:

python3Packages.buildPythonApplication (_final: {
  pname = "uvicorn";
  version = "0.55.0";
  pyproject = true;

  src = fetchPypi {
    inherit (_final)
      pname
      version
      ;
    hash = "sha256-tlrl8PMM3LwmoQS5PX0Zcjql9G/sORWmwkfVeVRJMxw=";
  };

  build-system = [
    python3Packages.hatchling
  ];

  dependencies = [
    python3Packages.click
    python3Packages.h11
    python3Packages.typing-extensions
  ];

  passthru.updateScript = nix-update-script { };

  allowSubstitutes = false;
  preferLocalBuild = true;

  meta = {
    description = "ASGI web server implementation for Python";
    homepage = "https://github.com/Kludex/uvicorn";
    license = lib.licenses.bsd3ClauseTso;
    mainProgram = "uvicorn";
  };
})
