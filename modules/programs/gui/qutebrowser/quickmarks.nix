{
  zen,
  ...
}:

{
  zen.programs.gui.qutebrowser.quickmarks = {
    homeManagerNixos =
      {
        lib,
        osConfig,
        ...
      }:
      let
        browsers = zen.programs.gui.browsers;
      in
      {
        programs.qutebrowser = {
          quickmarks = lib.mkMerge [
            (browsers.meta.bookmarks |> lib.mapAttrs (_: domain: "https://${domain}"))

            (
              (
                lib.attrNames osConfig.services.caddy.virtualHosts
                |> map (
                  domain:
                  let
                    withoutSuffix = lib.removeSuffix ".local" domain;
                    withUnderscores = lib.replaceStrings [ "." ] [ "_" ] withoutSuffix;
                  in
                  {
                    name = "_${withUnderscores}Local";
                    value = "https://${domain}";
                  }
                )
                |> lib.listToAttrs
              )
              |> lib.mkIf osConfig.services.caddy.enable
            )
          ];
        };
      };
  };
}
