{
  buildGoModule,
  fetchFromGitHub,
  lib,
}:

buildGoModule (_final: {
  pname = "zennotes-tui";
  version = "0.20.0";

  src = fetchFromGitHub {
    owner = "zennotes";
    repo = "tui";
    tag = "v${_final.version}";
    hash = "sha256-FU0MlgMdWH4jL+yEuMGXIT3j89LvPinNn4654YfM9+E=";
  };

  vendorHash = "sha256-sGHO+48ghb14bx0R8aT1lrYuG85h2MP7ZtIhwL/tzfY=";

  subPackages = [ "cmd/zn" ];

  ldflags = [
    "-s"
    "-w"
  ];

  meta = {
    description = "A terminal-native Telegram client built for keyboard-driven workflows";
    homepage = "https://github.com/sorokin-vladimir/tele";
    license = lib.licenses.gpl3Only;
    mainProgram = "tele";
  };
})
