{
  appimageTools,
  fetchurl,
  nix-update-script,
  stdenv,
  lib,
}:

appimageTools.wrapAppImage (_final: {
  pname = "vimma";
  version = "0.1.36";

  src =
    {
      x86_64-linux = fetchurl {
        url = "https://github.com/vimma-browser/vimma/releases/download/v${_final.version}/vimma-${_final.version}-x86_64.AppImage";
        hash = "sha256-X7ozS1AHlLln/FblWDmFjh65dcjsyi/NF4bXCHxLZOU=";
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
      install -Dm444 ${_final.contents}/usr/share/applications/vimma-vimma.desktop \
        -t $out/share/applications

      substituteInPlace $out/share/applications/vimma-vimma.desktop \
        --replace-fail 'Exec=vimma-open' 'Exec=vimma'

      cp -r ${_final.contents}/usr/share/icons $out/share
    '';

  passthru.updateScript = nix-update-script { };

  meta = {
    description = "A keyboard-first browser for people who live in the terminal. Built on Firefox.";
    homepage = "https://github.com/vimma-browser/vimma";
    license = lib.licenses.mpl20;
    mainProgram = "vimma";
  };
})
