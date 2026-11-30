{
  fetchFromGitHub,
  nix-update-script,
  yazi-plugins,
  lib,
}:

yazi-plugins.builder {
  pname = "convert.yazi";
  version = "0-unstable-2026-10-05";

  src = fetchFromGitHub {
    owner = "xuannhat999";
    repo = "convert.yazi";
    rev = "1d37103650dce0886c89a15ffe38043e84419b4e";
    hash = "sha256-n8Bk1zEE2S3kNDl0RkmzceCynISrIcPB9qHTC3k9BPs=";
  };

  passthru.updateScript = nix-update-script {
    extraArgs = [ "--version=branch" ];
  };

  meta = {
    description = "Yazi plugin to convert images";
    homepage = "https://github.com/JohWQ/convert.yazi";
    license = lib.licenses.mit;
  };
}
