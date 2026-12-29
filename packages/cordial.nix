{
  appimageTools,
  fetchurl,
  nix-update-script,
  stdenv,
  lib,
}:

appimageTools.wrapAppImage (_final: {
  pname = "cordial";
  version = "0.36.2";

  src =
    {
      x86_64-linux = fetchurl {
        url = "https://github.com/luohoa97/cordial/releases/download/v${_final.version}/Cordial-${_final.version}-0-g63d7391-x86_64.AppImage";
        hash = "sha256-drIpnXhhusKx67fYCaXiQRenfjRRhkza/j2OzbX5KVk=";
      };

      aarch64-linux = fetchurl {
        url = "https://github.com/luohoa97/cordial/releases/download/v${_final.version}/Cordial-${_final.version}-0-g63d7391-aarch64.AppImage";
        hash = "sha256-KvqNliLWg3MbcKdscn066Z6+4f3Qx/4/xst43vSiOro=";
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
    _pkgs.vulkan-loader
  ];

  extraInstallCommands =
    # bash
    ''
      install -Dm444 ${_final.contents}/usr/share/applications/io.github.luohoa97.Cordial.desktop \
         -t $out/share/applications

      substituteInPlace $out/share/applications/io.github.luohoa97.Cordial.desktop \
        --replace-fail 'Exec=cordial-shell' 'Exec=cordial'

      cp -r ${_final.contents}/usr/share/icons $out/share
    '';

  passthru.updateScript = nix-update-script { };

  meta = {
    description = "Open-source Roblox runtime for Linux.";
    homepage = "https://github.com/luohoa97/cordial";
    license = lib.licenses.gpl3Only;
    mainProgram = "cordial";
  };
})
