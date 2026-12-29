{
  appimageTools,
  fetchurl,
  nix-update-script,
  stdenv,
  lib,
}:

appimageTools.wrapAppImage (_final: {
  pname = "helium";
  version = "0.23.4.1";

  src =
    {
      x86_64-linux = fetchurl {
        url = "https://github.com/imputnet/helium-linux/releases/download/${_final.version}/helium-${_final.version}-x86_64.AppImage";
        hash = "sha256-6ZR36v3U5pecXNxpZRzKapBGi9h7g8PgeKO6KVoDaZs=";
      };

      aarch64-linux = fetchurl {
        url = "https://github.com/imputnet/helium-linux/releases/download/${_final.version}/helium-${_final.version}-arm64.AppImage";
        hash = "sha256-RpWm+F7ZUi/hGpvtmKkd8Dn0uzLRE8YVyZLM4z+I5Eo=";
      };
    }
    ."${stdenv.hostPlatform.system}" or (throw "Unsupported system: ${stdenv.hostPlatform.system}");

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
      install -Dm444 ${_final.contents}/helium.desktop -t $out/share/applications
      substituteInPlace $out/share/applications/helium.desktop \
        --replace-fail 'Exec=AppRun' 'Exec=helium'

      cp -r ${_final.contents}/usr/share/icons $out/share
    '';

  passthru.updateScript = nix-update-script { };

  meta = {
    description = "Private, fast, and honest web browser";
    homepage = "https://github.com/imputnet/helium-linux";
    license = lib.licenses.gpl3Only;
    mainProgram = "helium";
  };
})
