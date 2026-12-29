{
  fetchzip,
  ffmpeg,
  makeWrapper,
  mpv,
  nix-update-script,
  stdenv,
  yt-dlp,
  lib,
}:

stdenv.mkDerivation (_final: {
  pname = "iutui";
  version = "0.6.0";

  src =
    {
      x86_64-linux = fetchzip {
        url = "https://github.com/e12jassir/iutui/releases/download/v${_final.version}/iutui_${_final.version}_linux_amd64.tar.gz";
        hash = "sha256-+Cpy6OHBhclxrsRFrMtjn5HUg7zLP5H2kNdr3gEXVW8=";
        stripRoot = false;
      };
    }
    ."${stdenv.hostPlatform.system}" or (throw "Unsupported system: ${stdenv.hostPlatform.system}");

  nativeBuildInputs = [
    makeWrapper
  ];

  installPhase = ''
    install -Dm755 iutui $out/bin/iutui
  '';

  postFixup = ''
    wrapProgram $out/bin/iutui \
      --prefix PATH : ${
        lib.makeBinPath [
          ffmpeg
          mpv
          yt-dlp
        ]
      }
  '';

  passthru.updateScript = nix-update-script { };

  meta = {
    description = "Fast, keyboard-first YouTube TUI & CLI in Go powered by mpv IPC and yt-dlp — HD thumbnails, SponsorBlock.";
    homepage = "https://github.com/e12jassir/iutui";
    license = lib.licenses.mit;
    mainProgram = "iutui";
  };
})
