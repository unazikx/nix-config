{
  fetchFromGitHub,
  nix-update-script,
  rbw,
  lib,
}:

rbw.overrideAttrs (
  _final: _prev: {
    version = "1.15.0-unstable-2026-12-01";

    src = fetchFromGitHub {
      owner = "rylos";
      repo = "rbw";
      rev = "b6b80164596baed17bf1c78cd4a9ded4f3dc2bf9";
      hash = "sha256-L+JJ/kMdz1iP2D87mcpoL3gY92H0qkASAe/J3yWVI7s=";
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
