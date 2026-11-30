{
  fetchFromGitHub,
  nix-update-script,
  yazi-plugins,
  lib,
}:

yazi-plugins.builder {
  pname = "wl-clipboard.yazi";
  version = "0-unstable-2026-05-24";

  src = fetchFromGitHub {
    owner = "joels-claude-bot";
    repo = "wl-clipboard.yazi";
    rev = "5b2f3dd261b585c4c1fbf18bcf141b989b9a099e";
    hash = "sha256-q+lFRkXIzlVsy5c03fscifcfKKko4DuLE1bTpKDL0Qo=";
  };

  passthru.updateScript = nix-update-script {
    extraArgs = [ "--version=branch" ];
  };

  meta = {
    description = "Simple system clipboard for yazi";
    homepage = "https://github.com/alterkeyy/wl-clipboard.yazi";
    license = lib.licenses.mit;
  };
}
