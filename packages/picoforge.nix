{
  appimageTools,
  fetchurl,
  nix-update-script,
  stdenv,
  lib,
}:

appimageTools.wrapAppImage (_final: {
  pname = "picoforge";
  version = "0.11.0-edge.20261221.g9abee1b";

  src =
    {
      x86_64-linux = fetchurl {
        url = "https://github.com/librekeys/picoforge/releases/download/v${_final.version}/picoforge_${_final.version}_glibc-2.28_x86-64.AppImage";
        hash = "sha256-5yJDPbyF+hFpNyXYVPXXJDyGuJRUls2Ljmc1qHm3Ykg=";
      };

      aarch64-linux = fetchurl {
        url = "https://github.com/librekeys/picoforge/releases/download/v${_final.version}/picoforge_${_final.version}_glibc-2.28_aarch64.AppImage";
        hash = "sha256-XxJIk5EwXHrPC0rWqTCTsLNE4AS2cfVwq40Ij9rQLlE=";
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
    _pkgs.pcsclite
    _pkgs.hidapi
    _pkgs.udev
    _pkgs.alsa-lib
    _pkgs.libxkbcommon
    _pkgs.wayland
    _pkgs.vulkan-loader
    _pkgs.libx11
    _pkgs.libxcb
  ];

  extraInstallCommands =
    # bash
    ''
      install -Dm444 ${_final.contents}/in.suyogtandel.picoforge.desktop \
         -t $out/share/applications

      cp -r ${_final.contents}/usr/share/icons $out/share
    '';

  passthru.updateScript = nix-update-script { };

  meta = {
    description = "Open source commissioning tool for Pico FIDO security keys";
    homepage = "https://github.com/librekeys/picoforge";
    license = lib.licenses.agpl3Only;
    mainProgram = "picoforge";
  };
})
