{
  appimageTools,
  fetchurl,
  nix-update-script,
  stdenv,
  lib,

  withGOG ? true,
  withEGS ? true,
}:

appimageTools.wrapAppImage (_final: {
  pname = "heronite";
  version = "2.3.0";

  src =
    {
      x86_64-linux = fetchurl {
        url = "https://github.com/RafaelGoulartB/Heronite/releases/download/v${_final.version}/Heronite-x86_64.AppImage";
        hash = "sha256-vUke275ZVgZAfEcSVnOz7n08jbqXttjpslROlQNRjE8=";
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

  extraPkgs =
    _pkgs:
    [
      _pkgs.pcsclite
      _pkgs.hidapi
      _pkgs.udev
      _pkgs.alsa-lib
      _pkgs.libxkbcommon
      _pkgs.wayland
      _pkgs.vulkan-loader
      _pkgs.libx11
      _pkgs.libxcb
    ]
    ++ (lib.optional withEGS _pkgs.legendary-gl)
    ++ (lib.optional withGOG _pkgs.gogdl);

  extraInstallCommands =
    # bash
    ''
      install -Dm444 ${_final.contents}/app.heronite.Heronite.desktop -t $out/share/applications

      substituteInPlace $out/share/applications/app.heronite.Heronite.desktop \
        --replace-fail 'Exec=heronite-rs' 'Exec=heronite'

      cp -r ${_final.contents}/usr/share/icons $out/share
    '';

  passthru.updateScript = nix-update-script { };

  meta = {
    description = "Beautiful game launcher for Linux";
    homepage = "https://github.com/RafaelGoulartB/Heronite";
    license = lib.licenses.agpl3Only;
    mainProgram = "heronite";
  };
})
