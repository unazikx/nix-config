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
  version = "0.13.17";

  src =
    {
      x86_64-linux = fetchzip {
        url = "https://github.com/polblancoo/tubetui/releases/download/v${_final.version}/tubetui-x86_64-linux.tar.gz";
        hash = "sha256-T9gNzL1HR07gwqma6tGnWGRzL15/u9/RRqPkTaZy42E=";
      };
    }
    ."${stdenv.hostPlatform.system}" or (throw "Unsupported system: ${stdenv.hostPlatform.system}");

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
