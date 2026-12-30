{
  fetchFromGitHub,
  nix-update-script,
  rbw,
  lib,
}:

rbw.overrideAttrs (
  _final: _prev: {
    version = "1.15.0-unstable-2026-12-29";

    src = fetchFromGitHub {
      owner = "rylos";
      repo = "rbw";
      rev = "45f14ec208f4a208eedeb6672baf46d88c545290";
      hash = "sha256-3w+/ZkdNc01GcY9eRzv1znsDxo1GWScQxo+Fazi42GU=";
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
  }
)
