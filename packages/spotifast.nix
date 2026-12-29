{
  appimageTools,
  fetchurl,
  nix-update-script,
  stdenv,
  lib,
}:

appimageTools.wrapAppImage (_final: {
  pname = "spotifast";
  version = "0.18.0";

  src =
    {
      x86_64-linux = fetchurl {
        url = "https://github.com/crmne/spotifast/releases/download/v${_final.version}/spotifast-${_final.version}-x86_64.AppImage";
        hash = "sha256-UH9rAbU0eqsDwRthc2VBReaRD+hiRDN+29JXEowCNKs=";
      };

      aarch64-linux = fetchurl {
        url = "https://github.com/crmne/spotifast/releases/download/v${_final.version}/spotifast-${_final.version}-aarch64.AppImage";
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
    _pkgs.dbus
    _pkgs.libxkbcommon
    _pkgs.wayland
    _pkgs.libGL
    _pkgs.libx11
    _pkgs.libxcursor
    _pkgs.libxi
    _pkgs.libxrandr
  ];

  extraInstallCommands =
    # bash
    ''
      install -Dm444 ${_final.contents}/spotifast.desktop \
        -t $out/share/applications

      cp -r ${_final.contents}/usr/share/icons $out/share
    '';

  passthru.updateScript = nix-update-script { };

  meta = {
    description = "Fast native Spotify client with local playback and Spotify Connect";
    homepage = "https://spotifast.rocks";
    license = lib.licenses.mit;
    mainProgram = "spotifast";
  };
})
