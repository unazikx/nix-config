{
  zen,
  ...
}:

{
  flake-file.inputs = {
    # keep-sorted start block=yes newline_separated=yes
    driftwm = {
      type = "github";
      owner = "malbiruk";
      repo = "driftwm";
      group = "desktop";
    };
    # keep-sorted end
  };

  zen.programs.desktop.driftwm = {
    description = ''
      infinite canvas wayland
      like newm but other...idk
    '';

    includes = [
      zen.programs.desktop.driftwm.binds
      zen.programs.desktop.driftwm.settings
      zen.programs.desktop.keyring
      zen.programs.desktop.noctalia
      zen.programs.desktop.sunsetr
      zen.programs.desktop.uwsm
      zen.programs.terminal.foot
    ];

    nixos =
      {
        inputs,
        inputs',
        lib,
        config,
        ...
      }:
      let
        cfg = config.programs.driftwm;
      in
      {
        imports = [
          inputs.driftwm.nixosModules.driftwm
        ];

        programs.driftwm = {
          enable = true;
          package = inputs'.driftwm.packages.default;
        };

        programs.uwsm = {
          waylandCompositors.driftwm = {
            prettyName = "DriftWM";
            binPath = lib.getExe cfg.package;
          };
        };
      };

    homeManagerNixos =
      {
        inputs,
        pkgs,
        lib,
        config,
        osConfig,
        user,
        ...
      }:
      let
        cfg = config.wayland.windowManager.driftwm;
        osCfg = osConfig.programs.driftwm;
      in
      {
        imports = [
          inputs.driftwm.homeModules.driftwm
        ];

        wayland.windowManager.driftwm = {
          inherit (osCfg)
            enable
            package
            ;
        };

        xdg.configFile = {
          "driftwm/config.toml".onChange =
            # bash
            ''
              ${lib.getExe cfg.package} msg action reload-config
            '';
        };

        xdg.portal = {
          config.driftmw = {
            default = [ "wlr" ];
            "org.freedesktop.impl.portal.FileChooser" =
              if (user.hasAspect zen.programs.gui.ski) then "ski" else "gtk";
            "org.freedesktop.impl.portal.OpenURI" = "gtk";
            "org.freedesktop.impl.portal.ScreenCast" = "wlr";
            "org.freedesktop.impl.portal.Screenshot" = "wlr";
          };

          extraPortals = [
            pkgs.xdg-desktop-portal-termfilechooser
          ];
        };

        xdg.terminal-exec = {
          settings.driftwm = [ "foot.desktop" ];
        };
      };
  };
}
