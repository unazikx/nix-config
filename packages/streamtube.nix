{
  appimageTools,
  fetchurl,
  nix-update-script,
  stdenv,
  lib,
}:

appimageTools.wrapAppImage (_final: {
  pname = "streamtube";
  version = "android-v1.2.3";

  src =
    {
      x86_64-linux = fetchurl {
        url = "https://github.com/Avaneesh-Inamdar/Stream-Tube-Desktop/releases/download/v${_final.version}/StreamTube-${_final.version}-x86_64.AppImage";
        hash = "sha256-0i8mzdC9TJ0dGFBwK4pXfos8v7XeqxK5AYtVMhFQROg=";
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
    _pkgs.ffmpeg-headless
    _pkgs.fontconfig
    _pkgs.freetype
    _pkgs.libGL
    _pkgs.libx11
    _pkgs.libxcb
    _pkgs.libxcursor
    _pkgs.libxi
    _pkgs.libxkbcommon
    _pkgs.libxrandr
    _pkgs.mpv-unwrapped
    _pkgs.noto-fonts
    _pkgs.openssl
    _pkgs.sqlite
    _pkgs.vulkan-loader
    _pkgs.wayland
    _pkgs.yt-dlp
    _pkgs.zstd
  ];

  extraInstallCommands =
    # bash
    ''
      install -Dm444 ${_final.contents}/io.github.avaneesh_inamdar.StreamTube.desktop \
        -t $out/share/applications

      cp -r ${_final.contents}/usr/share/icons $out/share
    '';

  passthru.updateScript = nix-update-script { };

  meta = {
    description = "A YouTube desktop client in Rust + GPUI with SponsorBlock, DeArrow, RYD, local subscriptions & more";
    homepage = "https://github.com/Avaneesh-Inamdar/Stream-Tube-Desktop";
    license = lib.licenses.mit;
    mainProgram = "streamtube";
  };
})
