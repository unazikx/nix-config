{
  appimageTools,
  fetchurl,
  nix-update-script,
  stdenv,
  lib,
}:

appimageTools.wrapAppImage (_final: {
  pname = "serein";
  version = "1.0.0-nightly.20261129.108";

  src =
    {
      x86_64-linux = fetchurl {
        url = "https://github.com/ViceVerse-cz/Serein/releases/download/v${_final.version}/serein-v${_final.version}-Linux-X64.AppImage";
        hash = "sha256-4kKYoEtDfVjiBHGohM1js/zU1IEWK7Ju/wtvSzpAn24=";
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
    _pkgs.alsa-lib
    _pkgs.bubblewrap
    _pkgs.cairo
    _pkgs.fontconfig
    _pkgs.gdk-pixbuf
    _pkgs.glib
    _pkgs.glib-networking
    _pkgs.graphene
    _pkgs.gsettings-desktop-schemas
    _pkgs.gst_all_1.gst-libav
    _pkgs.gst_all_1.gst-plugins-bad
    _pkgs.gst_all_1.gst-plugins-base
    _pkgs.gst_all_1.gst-plugins-good
    _pkgs.gst_all_1.gstreamer
    _pkgs.gtk4
    _pkgs.libGL
    _pkgs.libglvnd
    _pkgs.libGLX
    _pkgs.libpulseaudio
    _pkgs.libsoup_3
    _pkgs.libx11
    _pkgs.libxcursor
    _pkgs.libxi
    _pkgs.libxkbcommon
    _pkgs.libxrandr
    _pkgs.pango
    _pkgs.pipewire
    _pkgs.vulkan-loader
    _pkgs.wayland
    _pkgs.webkitgtk_6_0
    _pkgs.xdg-dbus-proxy
  ];

  extraInstallCommands =
    # bash
    ''
      install -Dm444 ${_final.contents}/cz.viceverse.serein.desktop -t $out/share/applications
      cp -r ${_final.contents}/usr/share/icons $out/share
    '';

  passthru.updateScript = nix-update-script {
    extraArgs = [ "--version=unstable" ];
  };

  meta = {
    description = "Tiny, performant, native Discord client written in Rust (egui/wgpu)";
    homepage = "https://github.com/ViceVerse-cz/Serein";
    license = [
      lib.licenses.asl20
      lib.licenses.mit
    ];
    mainProgram = "serein";
  };
})
