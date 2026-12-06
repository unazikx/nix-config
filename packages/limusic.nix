{
  appimageTools,
  fetchurl,
  nix-update-script,
  stdenv,
  lib,
}:

appimageTools.wrapAppImage (_final: {
  pname = "limusic";
  version = "1.5.0";

  src =
    {
      x86_64-linux = fetchurl {
        url = "https://github.com/SimoHypers/limusic/releases/download/v${_final.version}/limusic_${_final.version}_amd64.AppImage";
        hash = "sha256-RutvHVnzA6bzR9mCs/8pHlctHFvbxXEYXGjp0tIlXtQ=";
      };
    }
    .${stdenv.hostPlatform.system} or (throw "Unsupported system: ${stdenv.hostPlatform.system}");

  contents = appimageTools.extract {
    inherit (_final)
      pname
      version
      src
      ;
  };

  extraInstallCommands =
    # bash
    ''
      install -Dm444 ${_final.contents}/limusic.desktop -t $out/share/applications
      # substituteInPlace $out/share/applications/app.heronite.Heronite.desktop \
      #   --replace-fail 'Exec=heronite-rs' 'Exec=heronite'

      cp -r ${_final.contents}/usr/share/icons $out/share
    '';

  passthru.updateScript = nix-update-script { };

  meta = {
    description = "Feature rich, native desktop, YouTube Music client.";
    homepage = "https://github.com/SimoHypers/limusic/tree/cd5e25ad8620b00ab392f37515b54d86430aceaf";
    license = lib.licenses.gpl3Only;
    mainProgram = "limusic";
  };
})
