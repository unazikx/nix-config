{
  appimageTools,
  fetchurl,
  nix-update-script,
  stdenv,
  lib,
}:

appimageTools.wrapAppImage (_final: {
  pname = "yapfast";
  version = "0.5.0";

  src =
    {
      x86_64-linux = fetchurl {
        url = "https://github.com/yapfast/yapfast/releases/download/v${_final.version}/Yapfast-${_final.version}-x86_64.AppImage";
        hash = "sha256-1AUHfUAQbGKg6RB25L/JSXFzt9T0ZtDnA3IkD72bKww=";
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

  extraPkgs = _pkgs: [
    _pkgs.libGL
    _pkgs.libgbm
    _pkgs.alsa-lib
    _pkgs.libpulseaudio
  ];

  extraInstallCommands =
    # bash
    ''
      install -Dm444 ${_final.contents}/usr/share/applications/io.github.yapfast.Yapfast.desktop -t $out/share/applications
      cp -r ${_final.contents}/usr/share/icons $out/share
    '';

  passthru.updateScript = nix-update-script { };

  meta = {
    description = "Yapfast, a native Discord client";
    homepage = "https://github.com/yapfast/yapfast";
    license = lib.licenses.gpl3Only;
    mainProgram = "yapfast";
  };
})
