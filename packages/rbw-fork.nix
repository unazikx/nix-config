{
  fetchFromGitHub,
  nix-update-script,
  rbw,
  lib,
}:

rbw.overrideAttrs (_final: {
  version = "1.15.0-unstable-2026-11-30";

  src = fetchFromGitHub {
    owner = "rylos";
    repo = "rbw";
    rev = "b701992b737502d01a52378ec239dc1512c7dfc1";
    hash = "sha256-wrtJO5VXjZ81bSd2ynbK8fSBETJ0XVMBzQk0rbwM+Pg=";
  };

  cargoHash = "sha256-Egq+gR7HfBrL26UBY8dXj5eAW0Gj9RqoW+LtW0nQWUE=";

  postInstall = ''
    install -Dm 0644 contrib/polkit/net.rbw.unlock.policy \
      -t $out/share/polkit-1/actions
  '';

  passthru.updateScript = nix-update-script {
    extraArgs = [ "--version=branch" ];
  };

  meta = {
    description = "Unofficial Bitwarden CLI — enhanced fork";
    homepage = "https://github.com/rylos/rbw";
    license = lib.licenses.mit;
    mainProgram = "rbw";
  };
})
