{
  ...
}:

{
  zen.programs.gui.serein = {
    description = ''
      rust based discord client
    '';

    homeManager =
      {
        self',
        pkgs,
        config,
        ...
      }:
      let
        json = pkgs.formats.json { };
        colors = config.lib.stylix.colors.withHashtag;
      in
      {
        home.packages = [
          self'.packages.serein
        ];

        xdg.dataFile = {
          "serein/extensions/themes/stylix/package.json".source = json.generate "serein-theme.json" {
            manifest = {
              kind = "theme";

              name = "Stylix";
              author = "Stylix";
              version = "unstable";

              id = "stylix";
              license = "WTFPL";
              api_version = 1;
            };

            theme = {
              "${config.stylix.polarity}" = {
                colors = {
                  accent = "${colors.base0D}FF";
                  accent_text = colors.base00;
                  base = colors.base00;
                  border = colors.base02;
                  chat = colors.base01;
                  danger = colors.base08;
                  hover = colors.base02;
                  link = colors.base0D;
                  mention_bg = colors.base01;
                  mention_text = colors.base0C;
                  muted = colors.base04;
                  positive = colors.base0B;
                  raised = colors.base02;
                  selected = colors.base03;
                  sidebar = colors.base00;
                  text = colors.base05;
                  text_strong = colors.base05;
                  warning = colors.base0A;
                };

                backdrop = null;
              };

              style = {
                transparency_blur = false;
                transparency = 15;
                blur = 50;
              };
            };
          };
        };
      };
  };
}
