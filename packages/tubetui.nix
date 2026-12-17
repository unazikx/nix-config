{
  autoPatchelfHook,
  fetchzip,
  ffmpeg,
  lib,
  makeWrapper,
  mpv,
  nix-update-script,
  stdenv,
  yt-dlp,
}:

stdenv.mkDerivation (_final: {
  pname = "tubetui";
  version = "0.13.11";

  src =
    {
      x86_64-linux = fetchzip {
        url = "https://github.com/polblancoo/tubetui/releases/download/v${_final.version}/tubetui-x86_64-linux.tar.gz";
        hash = "sha256-xUe4AMGJunn8kFV9h4ttL2q7Kq/Sd03HrhSb63Ik1jU=";
      };
    }
    .${stdenv.hostPlatform.system} or (throw "Unsupported system: ${stdenv.hostPlatform.system}");

  nativeBuildInputs = [
    autoPatchelfHook
    makeWrapper
  ];

  buildInputs = [
    stdenv.cc.cc.lib
  ];

  installPhase = ''
    runHook preInstall
    install -Dm755 $src/tubetui $out/bin/tubetui
    runHook postInstall
  '';

  postFixup = ''
    wrapProgram $out/bin/tubetui \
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
    description = "YouTube in the terminal: tabs, video embedded in kitty, subscriptions, playlists, history with resume, downloads, SponsorBlock, chapters, comments, browser login.";
    homepage = "https://github.com/polblancoo/tubetui";
    license = lib.licenses.agpl3Only;
    mainProgram = "tubetui";
  };
})
