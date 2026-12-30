{
  zen,
  ...
}:

{
  zen.programs.gui.qutebrowser.quickmarks = {
    homeManager =
      {
        lib,
        ...
      }:
      let
        browsers = zen.programs.gui.browsers;
      in
      {
        programs.qutebrowser = {
          quickmarks = browsers.meta.bookmarks |> lib.mapAttrs (_: domain: "https://${domain}");
        };
      };

    homeManagerNixos =
      {
        lib,
        osConfig,
        ...
      }:
      {
        programs.qutebrowser = {
          quickmarks =
            (
              (lib.listToAttrs (
                map (
                  domain:
                  let
                    withoutSuffix = lib.head (builtins.split "\\.jetpure\\.local" domain);
                    withUnderscores = lib.replaceStrings [ "." ] [ "_" ] withoutSuffix;
                  in
                  {
                    name = "_${withUnderscores}Local";
                    value = domain;
                  }
                ) (lib.attrNames osConfig.services.caddy.virtualHosts)
              ))
              |> lib.mapAttrs (_: value: "https://${value}")
            )
            |> lib.mkIf osConfig.services.caddy.enable;
        };
      };
  };
}
