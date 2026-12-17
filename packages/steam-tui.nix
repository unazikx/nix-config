{
  autoPatchelfHook,
  fetchzip,
  nix-update-script,
  stdenv,
  lib,
}:

stdenv.mkDerivation (_final: {
  pname = "steam-tui";
  version = "0.5.1";

  src = fetchzip {
    url = "https://github.com/vanyapoker/steam-tui/releases/download/v${_final.version}/steam-tui-x86_64-linux.tar.gz";
    hash = "sha256-K+lpZLGgZLKWeI+OFSky69JbwzBgMgfaiS71Y5ssmXI=";
    stripRoot = false;
  };

  nativeBuildInputs = [
    autoPatchelfHook
  ];

  buildInputs = [
    stdenv.cc.cc.lib
  ];

  dontBuild = true;

  installPhase = ''
    runHook preInstall
    mkdir -p $out
    cp -r * $out
    runHook postInstall
  '';

  passthru.updateScript = nix-update-script { };

  allowSubstitutes = false;
  preferLocalBuild = true;

  meta = {
    description = "TUI Steam launcher";
    homepage = "https://github.com/vanyapoker/steam-tui";
    license = lib.licenses.mit;
    mainProgram = "steam-tui";
  };
})
