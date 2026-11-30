{
  fetchFromGitHub,
  nix-update-script,
  stdenv,
}:

stdenv.mkDerivation {
  pname = "segoe-ui";
  version = "0-unstable-2024-05-16";

  src = fetchFromGitHub {
    owner = "mrbvrz";
    repo = "segoe-ui-linux";
    rev = "a89213b7136da6dd5c3638db1f2c6e814c40fa84";
    hash = "sha256-0KXfNu/J1/OUnj0jeQDnYgTdeAIHcV+M+vCPie6AZcU=";
  };

  installPhase = ''
    mkdir -p $out/share/fonts/truetype
    install -m644 $src/font/*.ttf $out/share/fonts/truetype/
  '';

  passthru.updateScript = nix-update-script {
    extraArgs = [ "--version=branch" ];
  };

  allowSubstitutes = false;
  preferLocalBuild = true;

  meta = {
    description = "Font used in Microsoft products for user interface text";
    homepage = "https://github.com/mrbvrz/segoe-ui-linux";
    license = {
      tag = "custom";
      shortName = "copyright";
      fullName = "Copyright (C) All rights reserved";
      url = "https://github.com/mrbvrz/segoe-ui-linux/raw/refs/heads/master/license.txt";
      free = false;
    };
  };
}
