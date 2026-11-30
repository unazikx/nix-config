{
  stdenvNoCC,
  lib,
}:

lib.extendMkDerivation {
  constructDrv = stdenvNoCC.mkDerivation;

  extendDrvArgs = _: args: {
    dontBuild = true;
    dontConfigure = true;

    installPhase = ''
      runHook preInstall

      mkdir -p $out
      cp -r . $out/

      runHook postInstall
    '';
  };
}
