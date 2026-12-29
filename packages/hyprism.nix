{
  appimageTools,
  fetchurl,
  nix-update-script,
  stdenv,
  lib,
}:

appimageTools.wrapAppImage (_final: {
  pname = "hyprism";
  version = "4.0.0";

  src =
    {
      x86_64-linux = fetchurl {
        url = "https://github.com/hyprismteam/Hyprism/releases/download/v${_final.version}/Hyprism-linux-x64-${_final.version}.AppImage";
        hash = "sha256-KQxyy9dlvLFLmxJ++aXPlyPG23XZ/NBnrKC0F8fvMog=";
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
    _pkgs.fontconfig
    _pkgs.libXcursor
    _pkgs.libXrender
    _pkgs.libXfixes
    _pkgs.libXrandr
    _pkgs.freetype
    _pkgs.libXext
    _pkgs.openssl
    _pkgs.libICE
    _pkgs.libX11
    _pkgs.libSM
    _pkgs.libGL
    _pkgs.libXi
    _pkgs.dbus
    _pkgs.gtk3
    _pkgs.zlib
    _pkgs.icu
  ];

  passthru.updateScript = nix-update-script { };

  meta = {
    description = "Unofficial, cross-platform Hytale launcher with isolated instances, mod discovery, and profile management";
    homepage = "https://github.com/hyprismteam/Hyprism";
    license = lib.licenses.gpl3Plus;
    mainProgram = "hyprism";
  };
})
