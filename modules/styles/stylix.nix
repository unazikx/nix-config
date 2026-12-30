{
  zen,
  ...
}:

{
  flake-file.inputs = {
    # keep-sorted start block=yes newline_separated=yes
    nix-cursors = {
      type = "github";
      owner = "lilleaila";
      repo = "nix-cursors";
      group = "styles";
    };

    stylix = {
      type = "github";
      owner = "nix-community";
      repo = "stylix";
      group = "styles";
    };

    # https://tinted-theming.github.io/tinted-gallery
    tinted-schemes = {
      type = "github";
      owner = "tinted-theming";
      repo = "schemes";
      group = "styles";
      flake = false;
    };
    # keep-sorted end
  };

  zen.styles.stylix = {
    includes = [
      zen.custom.stylix
    ];

    os =
      {
        self',
        config,
        ...
      }:
      let
        colors = config.lib.stylix.colors;
      in
      {
        stylix = {
          enable = true;
          overlays.enable = true;
          enableReleaseChecks = false;

          images = (
            self'.legacyPackages.images.override {
              colors = colors.toList;
            }
          );
        };
      };

    nixos =
      {
        inputs,
        ...
      }:
      {
        imports = [ inputs.stylix.nixosModules.stylix ];

        fonts = {
          enableDefaultPackages = true;
          fontDir.enable = true;
        };
      };

    homeManagerNixos =
      {
        self',
        pkgs,
        config,
        osConfig,
        ...
      }:
      let
        colors = config.lib.stylix.colors;
      in
      {
        stylix = {
          enable = true;
          overlays.enable = true;

          images = self'.legacyPackages.images.override {
            colors = colors.toList;
          };
        };

        home.enableNixpkgsReleaseCheck = false;

        xdg.dataFile."fonts/nixos-system".source = pkgs.symlinkJoin {
          name = "all-nixos-fonts";
          paths = osConfig.fonts.packages;
        };
      };

    homeManagerStandalone =
      {
        inputs,
        ...
      }:
      {
        imports = [ inputs.stylix.homeModules.stylix ];
      };
  };
}
