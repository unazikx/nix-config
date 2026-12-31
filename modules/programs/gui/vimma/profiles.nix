{
  zen,
  ...
}:

{
  zen.programs.gui.vimma-browser.profiles = {
    homeManagerNixos =
      {
        inputs,
        lib,
        osConfig,
        user,
        ...
      }:
      let
        browsers = zen.programs.gui.browsers;
      in
      {
        programs.vimma-browser = {
          profiles.${user.userName} = {
            search.force = true;

            bookmarks = {
              force = true;

              settings = lib.mkMerge [
                (
                  lib.mapAttrsToList (name: domain: {
                    inherit name;
                    url = "https://${domain}";
                  }) browsers.meta.bookmarks
                  |> lib.flatten
                )

                (
                  lib.attrNames osConfig.services.caddy.virtualHosts
                  |> lib.filter (lib.hasSuffix ".local")
                  |> map (
                    domain:
                    let
                      withoutSuffix = lib.removeSuffix ".local" domain;
                      withUnderscores = lib.replaceStrings [ "." ] [ "_" ] withoutSuffix;
                    in
                    {
                      name = "_${withUnderscores}Local";
                      url = "https://${domain}";
                    }
                  )
                  |> lib.mkIf osConfig.services.caddy.enable
                )
              ];
            };

            userChrome =
              # css
              ''
                * { outline: none !important; }
                #statuspanel { display: none !important; }
                #vimma-statusbar { visibility: collapse; }
              '';

            userContent =
              # css
              ''
                /* soon */
              '';

            extraConfig =
              (
                [
                  # keep-sorted start
                  "${inputs.betterfox}/Fastfox.js"
                  "${inputs.betterfox}/Peskyfox.js"
                  "${inputs.betterfox}/Securefox.js"
                  # "${inputs.betterfox}/Smoothfox.js"
                  "${inputs.betterfox}/user.js"
                  # keep-sorted end
                ]
                |> map (file: lib.readFile file)
              )
              |> lib.concatStringsSep "\n";
          };
        };
      };
  };
}
