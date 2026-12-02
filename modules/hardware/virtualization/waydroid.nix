{
  ...
}:

{
  # flake-file.inputs = {
  #   # keep-sorted start block=yes newline_separated=yes
  #   waydroid-script = {
  #     type = "github";
  #     owner = "casualsnek";
  #     repo = "waydroid_script";
  #     group = "virtualization";
  #   };
  #   # keep-sorted end
  # };

  zen.hardware.virtualization.waydroid = {
    description = ''
      android vm with kernel sharing

      not finished, not testedm vibecoded ye
    '';

    nixos =
      {
        inputs',
        pkgs,
        lib,
        config,
        ...
      }:
      let
        cfg = config.virtualisation.waydroid;
      in
      {
        virtualisation.waydroid = {
          enable = true;
        };

        systemd.services = {
          waydroid-init-setup = {
            after = [ "network-online.target" ];
            wants = [ "network-online.target" ];
            wantedBy = [ "multi-user.target" ];

            before = [
              "waydroid-container.service"
              "waydroid-extras-setup.service"
            ];

            unitConfig = {
              ConditionPathExists = "!/var/lib/waydroid/waydroid.cfg";
            };

            serviceConfig = {
              Type = "oneshot";
              RemainAfterExit = true;
              ExecStart = "${lib.getExe cfg.package}/bin/waydroid init -s VANILLA -f";
            };
          };

          waydroid-extras-setup = {
            after = [
              "network-online.target"
              "waydroid-init-setup.service"
            ];

            requires = [ "waydroid-init-setup.service" ];
            wants = [ "network-online.target" ];
            wantedBy = [ "multi-user.target" ];
            before = [ "waydroid-container.service" ];

            unitConfig = {
              ConditionPathExists = [
                "/var/lib/waydroid/waydroid.cfg"
                "!/var/lib/waydroid/.extras-installed"
              ];
            };

            serviceConfig = {
              Type = "oneshot";
              RemainAfterExit = true;
              ExecStart = pkgs.writeShellScript "install-waydroid-extras" ''
                ${lib.getExe inputs'.waydroid-script.packages.waydroid_script}/bin/waydroid_script \
                   install ${
                     [
                       # keep-sorted start
                       "libndk"
                       "microg"
                       "widevine"
                       # keep-sorted end
                     ]
                     |> lib.concatStringsSep " "
                   }

                touch /var/lib/waydroid/.extras-installed
              '';
            };
          };
        };
      };
  };
}
