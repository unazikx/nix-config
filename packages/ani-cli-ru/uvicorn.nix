{
  fetchPypi,
  nix-update-script,
  python3Packages,
  lib,
}:

python3Packages.buildPythonApplication (_final: {
  pname = "uvicorn";
  version = "0.56.0";
  pyproject = true;

  src = fetchPypi {
    inherit (_final)
      pname
      version
      ;
    hash = "sha256-BgoiogFG7/2g3CmoS1AFBKVkXzV7eW8uU8B1s5w8pEA=";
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
