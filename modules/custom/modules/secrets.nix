{
  zen,
  ...
}:

{
  zen.custom.secrets = {
    description = ''
      https://github.com/moeleak/flakes/blob/d779c5710b4f81187c2901597e9cd6e5ab5e0058/system/sops.nix#L83
    '';

    nixos =
      {
        pkgs,
        lib,
        host,
        ...
      }:
      let
        meta = zen.secrets.meta;

        hasSops = host.hasAspect zen.secrets.sopsnix;
        hasNixSecrets = host.hasAspect zen.secrets.nix-secrets;
      in
      {
        config = lib.mkIf (host.hasAspect zen.hardware.security.yubikey) {
          systemd.services.setup-yubikey-identity = {
            description = "Generate YubiKey age identity for secret decryption";

            requires = [
              "pcscd.socket"
            ];

            after = [
              "pcscd.socket"
              "pcscd.service"
              "systemd-udev-settle.service"
            ];

            before =
              lib.optionals hasSops [
                "sops-install-secrets.service"
                "sops-install-secrets-for-users.service"
              ]
              ++ lib.optionals hasNixSecrets [
                "nix-secrets-activate.service"
                "nix-secrets-activate-for-users.service"
              ];

            wantedBy = [
              "multi-user.target"
            ]
            ++ lib.optionals hasSops [
              "sops-install-secrets.service"
              "sops-install-secrets-for-users.service"
            ]
            ++ lib.optionals hasNixSecrets [
              "nix-secrets-activate.service"
              "nix-secrets-activate-for-users.service"
            ];

            path = [
              pkgs.age-plugin-yubikey
              pkgs.coreutils
            ];

            serviceConfig = {
              Type = "oneshot";
              RemainAfterExit = true;
              ExecStart = lib.getExe (
                pkgs.writeShellApplication {
                  name = "generate-yubikey-identity";

                  text =
                    # bash
                    ''
                      DEST=${lib.escapeShellArg meta.yubikey}
                      mkdir -p "$(dirname "$DEST")"

                      TMP_FILE=$(mktemp)
                      trap 'rm -f "$TMP_FILE"' EXIT

                      age-plugin-yubikey --identity > "$TMP_FILE"
                      install -m 0444 "$TMP_FILE" "$DEST"
                    '';

                  derivationArgs = {
                    allowSubstitutes = false;
                    preferLocalBuild = true;
                  };
                }
              );
            };
          };
        };
      };
  };
}
