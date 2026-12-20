{
  fetchFromGitHub,
  nix-update-script,
  rbw,
  lib,
}:

rbw.overrideAttrs (
  _final: _prev: {
    version = "1.15.0-unstable-2026-12-18";

    src = fetchFromGitHub {
      owner = "rylos";
      repo = "rbw";
      rev = "98013a4af196c6aee7991cbb20f94a501677b30c";
      hash = "sha256-WS6/X4ptuVebHu3PpbZ+0PidvSi8fP8W6kLa0PXKrQk=";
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
