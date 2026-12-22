{
  fetchFromGitHub,
  stdenvNoCC,
}:

stdenvNoCC.mkDerivation (_final: {
  pname = "gost-fonts";
  version = "0-unstable-2020-10-01";

  src = fetchFromGitHub {
    owner = "Lakovshchikov";
    repo = "gost-fonts";
    rev = "37498dccb53439fd0714ba5d8654f6dc46375013";
    hash = "sha256-evryi5VNGyUhDEmqzZ9OKLorranc1eWkkxuiZ72hYEU=";
  };

  dontConfigure = true;
  dontBuild = true;

  installPhase = ''
    runHook preInstall
    install -Dm644 *.TTF -t $out/share/fonts/truetype/gost
    runHook postInstall
  '';

  passthru.skipUpdate = true;

  allowSubstitutes = false;
  preferLocalBuild = true;

  meta = {
    description = "Russian GOST 2.304-81 engineering and symbol fonts";
    homepage = "https://github.com/Lakovshchikov/gost-fonts";
    license = {
      tag = "custom";
      shortName = "copyright";
      fullName = "Copyright (C) All rights reserved";
      url = "https://en.wikipedia.org/w/index.php?title=All_rights_reserved";
      free = false;
    };
  };
})
