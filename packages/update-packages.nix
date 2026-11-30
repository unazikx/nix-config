{
  writeShellApplication,
  nix,
  nix-update,
  system,
  lib,
}:

writeShellApplication {
  name = "update-packages";

  runtimeInputs = [
    nix
    nix-update
  ];

  text = ''
    mapfile -t packages < <(
      nix eval --raw ".#packages.${system}" --apply '
        ps:
          builtins.concatStringsSep "\n" (
            builtins.filter (
              name:
              let
                pkg = builtins.getAttr name ps;
              in
              builtins.isAttrs pkg
              && (pkg ? version)
              && !(pkg.passthru.skipUpdate or false)
            ) (builtins.attrNames ps)
          )
      '
    )

    for pkg in "''${packages[@]}"; do
      [[ -n "$pkg" ]] || continue
      echo "==> updating $pkg"

      if nix-update --quiet --flake --use-update-script "$pkg" "$@" > /dev/null 2>&1; then
        echo "    !!! success"
      else
        echo "    !!! failed"
      fi
    done
  '';

  derivationArgs = {
    passthru.skipUpdate = true;

    allowSubstitutes = false;
    preferLocalBuild = true;
  };

  meta = {
    description = "Simple mass-updater for Nix packages";
    homepage = "https://github.com/Mic92/nix-update";
    license = lib.licenses.mit;
    mainProgram = "update-packages";
  };
}
