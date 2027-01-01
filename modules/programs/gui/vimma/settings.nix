{
  zen,
  ...
}:

{
  zen.programs.gui.vimma-browser.settings = {
    homeManagerNixos =
      {
        self',
        lib,
        config,
        ...
      }:
      let
        browsers = zen.programs.gui.browsers;

        extensions = self'.legacyPackages.firefox-addons;

        colors = config.lib.stylix.colors.withHashtag;
        fonts = config.stylix.fonts;
      in
      {
        programs.vimma-browser = {
          # default config
          # \ https://github.com/vimma-browser/vimma/blob/main/packages/vimma-core/defaults.toml
          # \ https://github.com/vimma-browser/vimma/blob/main/packages/vimma-core/src/config/defaults.ts
          vimmaConfig = {
            import = [ "?testing.toml" ];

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

            search = {
              default = browsers.meta.defaultSearch.furry;
              aliases = (browsers.meta.search |> lib.mapAttrs (_: domain: "https://${domain}=%s"));
            };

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
