{
  fetchFromGitHub,
  nix-update-script,
  yazi-plugins,
  lib,
}:

yazi-plugins.builder {
  pname = "djvu-view.yazi";
  version = "0-unstable-2026-01-22";

  src = fetchFromGitHub {
    owner = "Shallow-Seek";
    repo = "djvu-view.yazi";
    rev = "c423cb0b9baceeac46124fcee2467d5480a3308c";
    hash = "sha256-isg1Pd7u3m+TjsPjEWRljTUvybaOJZuspaHUxJig6qw=";
  };

  passthru.updateScript = nix-update-script {
    extraArgs = [ "--version=branch" ];
  };

  meta = {
    description = "Yazi plugin for djvu preview";
    homepage = "https://github.com/Shallow-Seek/djvu-view.yazi";
    license = lib.licenses.mit;
  };
}
