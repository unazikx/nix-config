{
  ...
}:

{
  zen.programs.gui.yapfast = {
    description = ''
      rust based discord client
    '';

    homeManager =
      {
        self',
        # pkgs,
        # config,
        ...
      }:
      let
        # json = pkgs.formats.json { };
        # colors = config.lib.stylix.colors.withHashtag;
      in
      {
        home.packages = [
          self'.packages.yapfast
        ];

        xdg.dataFile = {
          # "serein/extensions/themes/stylix/package.json".source = json.generate "serein-theme.json" {};
        };
      };
  };
}
