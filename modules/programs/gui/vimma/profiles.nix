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
        config,
        osConfig,
        user,
        ...
      }:
      let
        browsers = zen.programs.gui.browsers;
        glanceCfg = osConfig.services.glance;

        cfg = config.programs.vimma-browser;
      in
      {
        programs.vimma-browser = {
          profiles.${user.userName} = {
            search = {
              force = true;

              engines = {
                google.metaData.hidden = true;
                bing.metaData.hidden = true;
                ddg.metaData.hidden = true;
                perplexity.metaData.hidden = true;
                wikipedia.metaData.hidden = true;
              };
            };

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
                /* #vimma-statusbar { visibility: collapse; } */
              '';

            userContent =
              # css
              ''
                .hint { visibility: collapse; }
              '';

            preConfig =
              (
                [
                  # keep-sorted start
                  "${inputs.betterfox}/Fastfox.js"
                  "${inputs.betterfox}/Peskyfox.js"
                  "${inputs.betterfox}/Securefox.js"
                  "${inputs.betterfox}/Smoothfox.js"
                  "${inputs.betterfox}/user.js"
                  # keep-sorted end
                ]
                |> map (file: lib.readFile file)
              )
              |> lib.concatStringsSep "\n";

            settings = {
              # keep-sorted start
              "browser.autofocus" = false;
              "browser.display.use_system_colors" = true;
              "browser.ml.linkPreview.enabled" = false;
              "browser.search.suggest.enabled" = true;
              "browser.search.suggest.enabled.private" = true;
              "browser.tabs.groups.enabled" = false;
              "browser.tabs.hoverPreview.showThumbnails" = false;
              "browser.tabs.inTitlebar" = 0;
              "browser.translations.enable" = false;
              "browser.uidensity" = 2;
              "browser.uitour.enabled" = false;
              "browser.urlbar.suggest.engines" = true;
              "extensions.autoDisableScopes" = 0;
              "extensions.update.enabled" = false;
              "general.smoothScroll" = false;
              "middlemouse.paste" = false;
              "mousebutton.4th.enabled" = false;
              "mousebutton.5th.enabled" = false;
              "mousewheel.default.delta_multiplier_x" = cfg.vimmaConfig.scroll.step;
              "mousewheel.default.delta_multiplier_y" = cfg.vimmaConfig.scroll.step;
              "narrate.enabled" = false;
              "reader.content_width" = 5;
              "reader.text_alignment" = "justify";
              "svg.context-properties.content.enabled" = true;
              "ui.key.menuAccessKeyFocuses" = false;
              "vimma.agent.cli.enabled" = false;
              # keep-sorted end

              "browser.startup.homepage" =
                if glanceCfg.enable then
                  "http://${glanceCfg.settings.server.host}:${toString glanceCfg.settings.server.port}"
                else
                  "about:home";
            };
          };
        };
      };
  };
}
