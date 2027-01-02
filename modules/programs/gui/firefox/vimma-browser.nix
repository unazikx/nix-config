{
  zen,
  ...
}:

{
  zen.programs.gui.firefox.vimma-browser = {
    description = ''
      firefox based browser with vi keys
    '';

    includes = [
      zen.custom.vimma-browser
      (zen.programs.gui.firefox.boilerplate "vimma-browser")
    ];

    homeManagerNixos =
      {
        self',
        inputs,
        lib,
        config,
        user,
        ...
      }:
      let
        cfg = config.programs.vimma-browser;

        extensions = self'.legacyPackages.firefox-addons;
        colors = config.lib.stylix.colors.withHashtag;
        fonts = config.stylix.fonts;
      in
      {
        programs.vimma-browser = {
          package = self'.packages.vimma.override {
            extraPolicies = cfg.policies;
          };

          profiles."${user.userName}" = {
            settings = {
              "mousewheel.default.delta_multiplier_x" = cfg.vimmaConfig.scroll.step;
              "mousewheel.default.delta_multiplier_y" = cfg.vimmaConfig.scroll.step;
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

            extensions.settings = {
              # keep-sorted start block=yes newline_separated=yes
              "84z74tXJKt8OUrTD@TSA".settings = {
                "selected_profile" = "1";
                "profiles"."1" = {
                  "profile_name" = user.userName;
                  "profile_color" = colors.base0B;
                  "TS_address" = "http://localhost:8223";
                  "catch_links" = 1;
                  "category_idx" = 0;
                  "clearing" = false;
                };
              };

              "uBlock0@raymondhill.net".settings = {
                selectedFilterLists = [
                  "ublock-filters"
                  "ublock-badware"
                  "ublock-privacy"
                  "ublock-unbreak"
                  "ublock-quick-fixes"
                ];
              };

              "{036a55b4-5e72-4d05-a06c-cba2dfcc134a}".settings = {
                hotkeys = {
                  hotkey-toggle-translation = "";
                  hotkey-translate-selected-text = "";
                  hotkey-swap-page-translation-service = "";
                  hotkey-show-original = "";
                  hotkey-translate-page-1 = "";
                  hotkey-translate-page-2 = "";
                  hotkey-translate-page-3 = "";
                  hotkey-hot-translate-selected-text = "";
                };

                autoTranslateWhenClickingALink = "no";
                neverTranslateLangs = [ "ru" ];
                originalUserAgent = "Mozilla/5.0 (X11; Linux x86_64; rv=146.0) Gecko/20100101 Firefox/146.0";
                pageTranslatorService = "google";
                popupPanelSection = 2;
                showButtonInTheAddressBar = "yes";
                showReleaseNotes = "no";
                showTranslateSelectedContextMenu = "no";
                targetLanguage = "ru";
                targetLanguages = [ "ru" ];
                translateClickingOnce = "yes";
                translateSelectedWhenPressTwice = "no";
                translateTextOverMouseWhenPressTwice = "no";
                useOldPopup = "no";
              };

              "{7a7a4a92-a2a0-41d1-9fd7-1e92480d612d}".settings = {
                dbInChromeStorage = true;
              };
              # keep-sorted end
            };
          };

          vimmaConfig = {
            import = [ "?imperative.toml" ];

            unbind.all = true;
            firefox.disable = "all";

            keys.prefix = "alt+space";

            modal = {
              insert_editing = false;

              normal = {
                "h" = "scroll.left";
                "j" = "scroll.down";
                "k" = "scroll.up";
                "l" = "scroll.right";
                "gg" = "scroll.top";
                "shift+g" = "scroll.bottom";
                "shift+h" = "history.back";
                "shift+l" = "history.forward";

                "o" = "urlbar.focus";
                "go" = "urlbar.focus";
                "shift+o" = "tab.new";
                "d" = "tab.close";
                "shift+d" = "tab.close";
                "prefix+shift+d" = "tab.close";
                "u" = "tab.restore";
                "shift+u" = "tab.restore";
                "shift+j" = "tab.next";
                "shift+k" = "tab.previous";
                "alt+j" = "tab.move_right";
                "alt+k" = "tab.move_left";
                "shift+t" = "tabline.hint";
                "m" = "tab.mute";

                "r" = "page.reload";
                "shift+r" = "page.reload_hard";
                "shift+plus" = "page.zoom_in";
                "minus" = "page.zoom_out";
                "backspace" = "page.zoom_reset";
                "pp" = "page.open_clipboard";
                "shift+p p" = "page.open_clipboard_new_tab";
                "yy" = "page.yank_url";
                "yg" = "link.yank";
                "gi" = "page.focus_input";

                "i" = "mode.insert";
                ":" = "command.open";
                "f" = "hint.follow";
                "shift+f" = "hint.follow_new_tab";
                "alt+f" = "hint.show_target";
                "v" = "hint.element";

                "/" = "find.forward";
                "?" = "find.backward";
                "n" = "find.next";
                "shift+n" = "find.previous";

                "b" = "bookmark.open_tab";
                "shift+b" = "toggle_bookmarks";
                "prefix+?" = "show_keybinds";
                "prefix+space" = "goto.picker";
                "prefix+a" = "addons.picker";
                "prefix+shift+a" = "addons.commands";
                "prefix+d" = "downloads.picker";
                "prefix+l" = "login.fill";
                "prefix+p" = "page.picture_in_picture";
              };

              insert = {
                "<Esc>" = "mode.normal";
              };

              command = {
                "<Esc>" = "command.cancel";
              };

              hint = {
                "<Esc>" = "hint.cancel";
                "q" = "hint.cancel";
              };

              help = {
                "<Esc>" = "help.close";
                "q" = "help.close";
                "/" = "help.filter";
              };

              element = {
                "<Esc>" = "mode.normal";
                "q" = "mode.normal";
                "v" = "hint.element";
                "j" = "element.next";
                "k" = "element.prev";
                "+" = "element.parent";
                "-" = "element.child";
                "y" = "element.yank";
                "gy" = "link.yank";
              };

              panel = {
                "<Esc>" = "panel.close";
                "q" = "panel.close";
                "b" = "panel.close";
                "<CR>" = "panel.open";
                "d" = "panel.close_tab";
                "j" = "panel.down";
                "k" = "panel.up";
                "<Down>" = "panel.down";
                "<Up>" = "panel.up";
                "gg" = "panel.first";
                "G" = "panel.last";
                "h" = "bookmarks.collapse";
                "l" = "bookmarks.expand";
                "t" = "bookmarks.open_tab";
                "y" = "bookmarks.yank";
                "/" = "bookmarks.filter";
              };
            };

            addons.keys = {
              "${extensions.traduzir-paginas-web.addonId}/hotkey-toggle-translation" = "prefix+t";
            };

            # search = {
            #   default = browsers.meta.defaultSearch.furry;
            #   aliases = (browsers.meta.search |> lib.mapAttrs (_: domain: "https://${domain}=%s"));
            # };

            bookmarks = {
              root = "all";
              write_back = "none";
            };

            downloads = {
              notice = true;
              notify = "plain";
            };

            passwords = {
              save = false;
              manager = "auto";
            };

            ui = {
              toolbar = "hidden";
              bookmarks_toolbar = "newtab";
              pdf_outline = "shown";
              tabline = "auto";
              tabline_mouse = true;
              tabline_width = 24;
            };

            statusbar = {
              tab = true;
              progress = "both";
            };

            tabs = {
              sleep_after = 120;
              sleep_on_low_memory = true;
              close_last = "picker";
              search_closed = "last";
            };

            panel.numbers = "hybrid";
            scroll.step = 50;

            updates = {
              check = false;
              release_notes = false;
            };

            theme = {
              font = fonts.sansSerif.name;
              font_size = fonts.sizes.applications;

              colors = {
                mode = config.stylix.polarity;
                accent = colors.base03;
                selection = colors.base03;
                muted = colors.base03;
                background = colors.base00;
                dark_background = colors.base00;
                darker_background = colors.base00;
                lighter_background = colors.base00;
                foreground = colors.base05;
                dark_foreground = colors.base04;
                light_foreground = colors.base06;
                bright_foreground = colors.base07;
                red = colors.base08;
                yellow = colors.base0A;
                orange = colors.base09;
                green = colors.base0B;
                cyan = colors.base0C;
                blue = colors.base0D;
                magenta = colors.base0E;
                brown = colors.base0F;
                bright_red = colors.base08;
                bright_yellow = colors.base0A;
                bright_green = colors.base0B;
                bright_cyan = colors.base0C;
                bright_blue = colors.base0D;
                bright_magenta = colors.base0E;
                split_1 = colors.base08;
                split_2 = colors.base09;
                split_3 = colors.base0A;
                split_4 = colors.base0B;
                split_5 = colors.base0C;
                split_6 = colors.base0D;
                split_7 = colors.base0E;
                split_8 = colors.base0F;
                split_9 = colors.base04;
                logo_text = colors.base04;
              };
            };
          };
        };
      };
  };
}
