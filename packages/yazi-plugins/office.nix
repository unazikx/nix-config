{
  fetchFromGitHub,
  nix-update-script,
  yazi-plugins,
  lib,
}:

yazi-plugins.builder {
  pname = "office.yazi";
  version = "0-unstable-2026-11-21";

  src = fetchFromGitHub {
    owner = "lap1nou";
    repo = "office.yazi";
    rev = "df82c93b122a281943395326022bc1cf9011bd75";
    hash = "sha256-kixSCcI0tyLaftBKtSuY5L5vAiDKaEbzBAhfqrQ16yk=";
  };

  passthru.updateScript = nix-update-script {
    extraArgs = [ "--version=branch" ];
  };

  meta = {
    description = "Documents previewer plugin, using libreoffice";
    homepage = "https://github.com/cwelsys/office.yazi";
    license = lib.licenses.mit;
  };
}
