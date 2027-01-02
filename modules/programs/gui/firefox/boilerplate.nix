{
  zen,
  ...
}:

{
  flake-file.inputs = {
    # keep-sorted start block=yes newline_separated=yes
    betterfox = {
      type = "github";
      owner = "yokoffing";
      repo = "betterfox";
      group = "media";
      flake = false;
    };
    # keep-sorted end
  };

  zen.programs.gui.firefox.boilerplate = name: {
    description = ''
      boilerplate for firefox-based browser ${name}
    '';

    homeManagerNixos =
      {
        self',
        lib,
        config,
        osConfig,
        user,
        ...
      }:
      let
        browsers = zen.programs.gui.browsers;
        cfg = config.programs."${name}";

        extensions = self'.legacyPackages.firefox-addons;
        glanceCfg = osConfig.services.glance;
      in
      {
        programs."${name}" = {
          enable = true;

          profiles.${user.userName} = {
            extensions = {
              force = true;

              packages = [
                # keep-sorted start
                extensions.protondb-for-steam
                extensions.sponsorblock
                extensions.steam-database
                extensions.styl-us
                extensions.torrserver-adder
                extensions.traduzir-paginas-web
                extensions.ublock-origin
                # keep-sorted end
              ];
            };

            search = {
              force = true;

              order = [ ];
              default = browsers.meta.defaultSearch;
              engines =
                browsers.meta.search
                |> lib.mapAttrs (
                  name: url: {
                    name = name;
                    urls = [ { template = "https://${url}={searchTerms}"; } ];
                    definedAliases = [ "@${lib.toLower name}" ];
                  }
                );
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

            settings = {
              # keep-sorted start
              "browser.autofocus" = false;
              "browser.display.use_system_colors" = true;
              "browser.download.alwaysOpenPanel" = false;
              "browser.download.autohideButton" = false;
              "browser.ml.linkPreview.enabled" = false;
              "browser.search.suggest.enabled" = true;
              "browser.search.suggest.enabled.private" = true;
              "browser.tabs.groups.enabled" = false;
              "browser.tabs.hoverPreview.showThumbnails" = false;
              "browser.tabs.inTitlebar" = 0;
              "browser.translations.enable" = false;
              "browser.uidensity" = 0;
              "browser.uitour.enabled" = false;
              "browser.urlbar.suggest.engines" = true;
              "extensions.autoDisableScopes" = 0;
              "extensions.update.enabled" = false;
              "general.smoothScroll" = false;
              "middlemouse.paste" = false;
              "mousebutton.4th.enabled" = false;
              "mousebutton.5th.enabled" = false;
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

          policies = {
            # keep-sorted start block=yes
            AutofillAddressEnabled = false;
            AutofillCreditCardEnabled = false;
            CaptivePortal = false;
            DisableFirefoxAccounts = true;
            DisableFirefoxScreenshots = true;
            DisableFirefoxStudies = true;
            DisableFormHistory = true;
            DisablePocket = true;
            DisableTelemetry = true;
            DontCheckDefaultBrowser = true;
            EnableTrackingProtection = {
              Value = true;
              Locked = true;
              Cryptomining = true;
              Fingerprinting = false;
              EmailTracking = true;
            };
            ExtensionSettings = builtins.listToAttrs (
              map (extension: {
                name = extension.addonId;
                value = {
                  default_area = "menupanel";
                };
              }) cfg.profiles.${user.userName}.extensions.packages
            );
            FirefoxHome.Snippets = false;
            GenerativeAI.Enabled = false;
            NetworkPrediction = false;
            PDFjs.Enabled = false;
            SanitizeOnShutdown = {
              Cache = true;
              Downloads = true;
              FormData = true;
              OfflineApps = true;
            };
            SearchEngines = {
              Remove = [
                "Google"
                "Bing"
                "DuckDuckGo"
                "Perplexity"
                "Wikipedia (en)"
              ];
            };
            # keep-sorted end
          };
        };

        xdg.mimeApps = {
          defaultApplicationPackages = cfg.package |> lib.singleton;
        };
      };
  };
}
