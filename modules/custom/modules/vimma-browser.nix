{
  zen.custom.vimma-browser = {
    homeManagerNixos =
      {
        inputs,
        pkgs,
        lib,
        config,
        ...
      }:
      let
        toml = pkgs.formats.toml { };
        cfg = config.programs.vimma-browser;

        modulePath = [
          "programs"
          "vimma-browser"
        ];

        mkFirefoxModule = import "${inputs.home-manager}/modules/programs/firefox/mkFirefoxModule.nix";
      in
      {
        imports = lib.flatten [
          (mkFirefoxModule {
            name = "Vimma Browser";
            inherit modulePath;

            wrappedPackageName = "vimma-browser";

            platforms = {
              linux.configPath = "${config.xdg.configHome}/vimma/vimma";
              darwin.configPath = "Library/Application Support/Vimma";
            };
          })

          # (
          #   let
          #     attrset = {
          #       name = "vimma-browser";
          #       humanName = "Vimma Browser";
          #     };
          #   in
          #   lib.modules.importApply "${inputs.stylix}/modules/firefox/each-config.nix" {
          #     # i dont fucking know!!!
          #     # why is this shit so weird?
          #     # https://github.com/nix-community/stylix/blob/49808b874996eaaa83cf252f04768272180b78d6/modules/firefox/each-config.nix#L15
          #     # https://github.com/nix-community/stylix/blob/49808b874996eaaa83cf252f04768272180b78d6/stylix/mk-target.nix#L154
          #     mkTarget = import "${inputs.stylix}/stylix/mk-target.nix" attrset;
          #     inherit (attrset)
          #       name
          #       humanName
          #       ;
          #   }
          # )
        ];

        options = lib.setAttrByPath modulePath {
          vimmaConfig = lib.mkOption {
            type = toml.type;
            default = { };
            description = "Vimma options in TOML format.";
          };
        };

        config = lib.mkIf cfg.enable {
          xdg.configFile = {
            "vimma/config.toml".source = lib.mkIf (cfg.vimmaConfig != { }) (
              toml.generate "vimma-config.toml" cfg.vimmaConfig
            );
          };
        };
      };
  };
}
