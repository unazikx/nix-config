{
  ...
}:

{
  zen.hardware.security.yubikey = {
    description = ''
      module for
    '';

    wiki = {
      "Yubikey" = {
        extra = ''
          i buyed this [tenstar rp2350usb](https://aliexpress.ru/item/1005008624373149.html)

          and programmed via [rs-key](https://themaxmur.github.io/RS-Key) to Yubikey 5

          dont use picoforge flake directly, that have 6.0.0 version,
          here is latest from [jetcookies](https://github.com/nix-community/nur-combined/blob/main/repos/jetcookies/pkgs/picoforge/default.nix)

          use `sudo pamu2fcfg -N` and `sudo -u nixzoid pamu2fcfg -N` for generate pam to use Yubikey
        '';

        links = [
          {
            name = "rs-key";
            link = "https://github.com/TheMaxMur/RS-Key";
            logo = "https://avatars.githubusercontent.com/u/31189199";
          }
          {
            name = "picoforge";
            link = "https://github.com/librekeys/picoforge";
            logo = "https://avatars.githubusercontent.com/u/253655950";
          }
          {
            name = "qol-yubikeys";
            link = "https://unmovedcentre.com/posts/improving-qol-on-nixos-with-yubikey";
            logo = "https://unmovedcentre.com/img/emergentmind_avatar_200k.jpeg";
          }
        ];
      };
    };

    nixos =
      {
        pkgs,
        lib,
        config,
        ...
      }:
      {
        environment.systemPackages = [
          pkgs.age-plugin-yubikey
          pkgs.libfido2
          pkgs.opensc
          pkgs.pcsc-tools
          pkgs.yubikey-manager
        ];

        programs = {
          yubikey-manager.enable = true;
          yubikey-touch-detector.enable = true;
        };

        services.yubikey-agent = {
          enable = true;
        };

        services.pcscd = {
          enable = true;
          plugins = lib.mkForce [
            pkgs.ccid
          ];
        };

        services.udev = {
          enable = true;
          packages = [
            pkgs.libfido2
            pkgs.yubikey-manager
            pkgs.yubikey-personalization
          ];
        };

        systemd.services.pcscd = {
          serviceConfig = {
            ExecStartPre = lib.mkForce "-${pkgs.toybox}/bin/pkill -x pcscd";
            ExecStart = lib.mkForce [
              ""
              "${config.services.pcscd.package}/bin/pcscd -f"
            ];

            Restart = "always";
          };
        };
      };

    provides.jetpure = {
      nixos =
        {
          self',
          ...
        }:
        {
          environment.systemPackages = [
            self'.packages.picoforge
          ];

          # security.pam = {
          #   u2f = {
          #     enable = true;

          #     settings = {
          #       authfile = config.security.nix-secrets.secrets."password-authfile".path;
          #       control = "required";
          #       cue = true;
          #     };
          #   };

          #   services = {
          #     login.u2fAuth = true;
          #   };
          # };

          # security.nix-secrets.secrets = {
          #   "password-authfile" = { };
          # };
        };
    };
  };
}
