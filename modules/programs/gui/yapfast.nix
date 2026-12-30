{
  ...
}:

{
  zen.programs.gui.yapfast = {
    description = ''
      rust based discord client
    '';

    homeManagerNixos =
      {
        self',
        # pkgs,
        # config,
        ...
      }:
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
