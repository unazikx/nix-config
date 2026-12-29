{
  ...
}:

{
  zen.games.steam-config.non-steam-games = {
    description = ''
      side games from nixpkgs and not only
      packaged to steam, cause xdg desktop is shi
    '';

    homeManagerNixos =
      {
        lib,
        config,
        ...
      }:
      let
        steamapps = "${config.xdg.dataHome}/Steam/steamapps";
        cfg = config.programs.steam.config;

        mkGames = (
          options:
          lib.mapAttrs (
            _: attrs:
            [
              options
              attrs
            ]
            |> lib.mkMerge
          )
        );
      in
      {
        programs.steam.config = {
          nonSteamApps =
            [
              (mkGames
                {
                  enable = lib.mkDefault false; # by default disabled
                  env = {
                    STEAM_COMPAT_DATA_PATH = "${steamapps}/compatdata/0";
                  };
                }
                {
                  # keep-sorted start block=yes newline_separated=yes
                  # ...
                  # keep-sorted end
                }
              )

              (mkGames
                {
                  enable = lib.mkDefault false; # by default disabled
                  compatTool = cfg.defaultCompatTool;
                  env = {
                    STEAM_COMPAT_DATA_PATH = "${steamapps}/compatdata/0";
                  };
                }
                {
                  # keep-sorted start block=yes newline_separated=yes
                  # ...
                  # keep-sorted end
                }
              )
            ]
            |> lib.mkMerge;
        };
      };
  };
}
