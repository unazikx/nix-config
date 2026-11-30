{
  fetchFromGitHub,
  nix-update-script,
  yazi-plugins,
  lib,
}:

yazi-plugins.builder {
  pname = "torrent-preview.yazi";
  version = "0-unstable-2026-08-19";

  src = fetchFromGitHub {
    owner = "kirasok";
    repo = "torrent-preview.yazi";
    rev = "d745df633a4a52f9621eeab46e74a54e8c056a56";
    hash = "sha256-nC8mIGB4wQftDMRXKprvF4SThNdvueCLQ8REiPs8HUY=";
  };

  passthru.updateScript = nix-update-script {
    extraArgs = [ "--version=branch" ];
  };

  meta = {
    description = "Yazi plugin to preview bittorrent files";
    homepage = "https://github.com/kirasok/torrent-preview.yazi";
    license = lib.licenses.agpl3Only;
  };
}
