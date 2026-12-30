{
  ...
}:

{
  zen.games.umu-launcher = {
    description = ''
      universal windows apps launcher
      based on steam container
    '';

    homeManagerNixos =
      {
        pkgs,
        config,
        ...
      }:
      let
        steam = config.programs.steam.config.defaultCompatTool;
      in
      {
        home.packages = [
          (pkgs.umu-launcher.override {
            extraEnv = {
              PROTONPATH = steam.steamcompattool;
            };
          })
        ];
      };
  };
}
