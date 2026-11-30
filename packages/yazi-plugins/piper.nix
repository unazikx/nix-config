{
  fetchFromGitHub,
  nix-update-script,
  yaziPlugins,
  lib,
}:

yaziPlugins.mkYaziPlugin (_final: {
  pname = "piper.yazi";
  version = "1.1.1";

  src = fetchFromGitHub {
    owner = "alberti42";
    repo = "faster-piper.yazi";
    rev = "488170b15f2415936ff3529d578a2d0c0d4837ba";
    hash = "sha256-a7/KTIoIU9idxhYmYFsp6/ezmiBK/mEYfEz9zqZZiEU=";
  };

  passthru.updateScript = nix-update-script {
    extraArgs = [ "--version=branch" ];
  };

  meta = {
    description = "Pipe any shell command as a cached previewer";
    homepage = "https://github.com/alberti42/faster-piper.yazi";
    license = lib.licenses.mit;
  };
})
