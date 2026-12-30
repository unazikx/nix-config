{
  zen,
  ...
}:

{
  zen.programs.gui.ski = {
    description = ''
      another best gui file manager
    '';

    homeManagerNixos =
      {
        self',
        pkgs,
        lib,
        config,
        user,
        ...
      }:
      let
        package = self'.packages.ski;
        json = pkgs.formats.json { };
        colors = config.lib.stylix.colors.withHashtag;
      in
      {
        home.packages = package |> lib.singleton;

        xdg.configFile = {
          "ski/managed.json".source = json.generate "ski-config.json" {
            language = "system";
            theme = "custom:stylix";
            font = "${pkgs.inter}/share/fonts/truetype/InterVariable.ttf";
            font_name = "Inter Variable";
            icon_style = "System";
            density = "Spacious";
            corner_scale = 0.6;

            show_status_bar = true;
            show_thumbnails = true;
            remote_previews = true;
            show_extensions = true;
            relative_dates = true;
            decimal_units = false;
            folder_sizes = "Always";
            size_on_disk = false;

            folders_first = true;
            show_hidden = false;
            type_to_filter = false;
            type_ahead = true;

            hidden_places = [
              "Bookmarks"
              "Recent"
            ];

            shown_places = [
              "ConnectToServer"
            ];

            search_scope = "Everywhere";
            search_case = false;
            search_contents = false;

            plugins = {
              actions = true;
              checksum = true;
              git = true;
              quick_look = true;
              tags = true;
            };
          };

          "ski/actions/handlr.json".source = lib.mkIf (user.hasAspect zen.programs.cli.handlr) (
            json.generate "ski-config.json" {
              name = "Handlr";
              command = "handlr open \"$@\"";
            }
          );
        };

        xdg.stateFile = {
          "ski/themes/stylix.json".source = json.generate "ski-stylix.json" {
            name = "Paradise";
            light = config.stylix.polarity == "light";

            # why it is catpuccin names? tf
            base = colors.base00;
            mantle = colors.base01;
            crust = colors.base02;
            text = colors.base05;
            subtext0 = colors.base04;
            subtext1 = colors.base04;
            surface0 = colors.base00;
            surface1 = colors.base00;
            surface2 = colors.base02;
            accent = colors.base0E;
            peach = colors.base09;
            green = colors.base0B;
            red = colors.base08;
            yellow = colors.base0A;
          };
        };

        xdg.portal = {
          extraPortals = [
            package
          ];
        };

        home.sessionVariables = {
          GTK_USE_PORTAL = "1";
        };

        xdg.mimeApps = {
          defaultApplicationPackages = package |> lib.singleton;
        };
      };
  };
}
