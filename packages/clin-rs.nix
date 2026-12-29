{
  appimageTools,
  fetchurl,
  nix-update-script,
  stdenv,
  lib,
}:

# appimage until not appeared in nixpkgs
appimageTools.wrapAppImage (_final: {
  pname = "clin-rs";
  version = "0.14.3";

  src =
    {
      x86_64-linux = fetchurl {
        url = "https://github.com/reekta92/clin-rs/releases/download/v${_final.version}/clin-rs-${_final.version}-x86_64.AppImage";
        hash = "sha256-soEg4xBojYCvwp8JvnirIkD8mEEPT89nF6EspPBChNs=";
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

  extraPkgs = _pkgs: [
    # _pkgs.tesseract
    _pkgs.wl-clipboard
    # _pkgs.xclip
    _pkgs.markitdown
    _pkgs.curl
  ];

  extraInstallCommands =
    # bash
    ''
      install -Dm444 ${_final.contents}/usr/share/applications/clin.desktop \
         -t $out/share/applications

      substituteInPlace $out/share/applications/clin.desktop \
        --replace-fail 'Exec=clin' 'Exec=clin-rs'

      cp -r ${_final.contents}/usr/share/icons $out/share
    '';

  passthru.updateScript = nix-update-script { };

  meta = {
    description = "Note writer alike Obsidian";
    homepage = "https://github.com/reekta92/clin-rs";
    license = lib.licenses.gpl3Only;
    mainProgram = "clin-rs";
  };
})
