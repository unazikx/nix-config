{
  zen,
  ...
}:

{
  flake-file.inputs = {
    # keep-sorted start block=yes newline_separated=yes
    glide-browser-nix = {
      type = "github";
      owner = "glide-browser";
      repo = "glide.nix";
      group = "media";
    };
    # keep-sorted end
  };

  zen.programs.gui.firefox.glide-browser = {
    description = ''
      firefox based browser with vi keys
    '';

    includes = [
      (zen.programs.gui.firefox.boilerplate "glide-browser")
    ];

    homeManagerNixos =
      {
        inputs,
        config,
        user,
        ...
      }:
      let
        colors = config.lib.stylix.colors.withHashtag;
      in
      {
        imports = [
          inputs.glide-browser-nix.homeModules.default
        ];

        programs.glide-browser = {
          profiles."${user.userName}" = {
            settings = {
              "mousewheel.default.delta_multiplier_x" = 50;
              "mousewheel.default.delta_multiplier_y" = 50;

              "browser.uiCustomization.state" = builtins.toJSON {
                currentVersion = 20;
                newElementCount = 5;
                placements = {
                  TabsToolbar = [ ];
                  nav-bar = [
                    "glide-toolbar-mode-button"
                    "urlbar-container"
                    "downloads-button"
                    "unified-extensions-button"
                  ];
                };
              };
            };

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
        };

        xdg.configFile = {
          "glide/glide.ts".text =
            # typescript
            ''
              // Glide options
              glide.include("imperative.ts");

              glide.o.yank_highlight = "${colors.base0A}";
              glide.o.hint_size = "18px";
              glide.o.hint_chars = "asdfghjkl";
              glide.o.native_tabs = "show";

              for (const m of glide.keymaps.list()) glide.keymaps.del(m.mode, m.lhs);

              // UI Styles
              glide.styles.add(
                css`
                  #statuspanel,
                  .tab-close-button {
                    display: none !important;
                  }
                `,
                { id: "hide-elements" },
              );

              glide.styles.add(
                css`
                  #which-key {
                    top: 50% !important;
                    left: 50% !important;
                    right: auto !important;
                    bottom: auto !important;
                    transform: translate(-50%, -50%) !important;
                  }
                `,
                { id: "which-key-position" },
              );

              // Firefox CSS hacks
              const REMOTE_CSS = [
                "autohide_navigation_button",
                "centered_tab_content",
                "compact_extensions_panel",
                "hide_tabs_with_one_tab",
                "iconized_main_menu",
                "integrated_searchbar_popup",
                "minimal_text_fields",
                "more_visible_tab_icon",
                "navbar_below_content",
                "numbered_tabs",
                "rounded_menupopups",
                "tab_separator_lines",
                "tabs_fill_available_width",
                "urlbar_centered_text",
                "urlbar_popup_full_width",
              ].map(
                (n) => "https://mrotherguy.github.io/firefox-csshacks/chrome/" + n + ".css",
              );

              Promise.all(REMOTE_CSS.map((u) => fetch(u).then((r) => r.text()))).then((css) =>
                glide.styles.add(css.join("\n"), { id: "remote-css" }),
              );

              // Helpers
              const getNotifyStack = () => {
                const existing = document.getElementById("glide-notify-stack");
                if (existing) return existing;

                return Object.assign(
                  document.documentElement.appendChild(
                    Object.assign(document.createElement("div"), {
                      style: [
                        "position: fixed",
                        "bottom: 12px",
                        "right: 12px",
                        "display: flex",
                        "flex-direction: column",
                        "gap: 8px",
                        "align-items: flex-end",
                        "z-index: 999999",
                        "pointer-events: none",
                      ].join("; "),
                    }),
                  ),
                  { id: "glide-notify-stack" },
                );
              };

              const notify = (text: string) => {
                const stack = getNotifyStack();
                const el = document.createElement("div");
                Object.assign(el, {
                  textContent: text,
                  style: [
                    "padding: 8px 14px",
                    "border-radius: 8px",
                    "background: var(--glide-bg)",
                    "color: var(--glide-fg)",
                    "border: 2px solid var(--glide-of-bg)",
                    "font: 14px Inter",
                    "max-width: 40vw",
                    "overflow: hidden",
                    "text-overflow: ellipsis",
                    "white-space: nowrap",
                    "pointer-events: auto",
                  ].join("; "),
                });
                stack.appendChild(el);
                setTimeout(() => el.remove(), 2000);
              };

              const moveTab = async (delta: number) => {
                const tabs = await browser.tabs.query({ currentWindow: true });
                const active = tabs.find((t) => t.active);
                if (!active?.id) return;

                const pinned = tabs.filter((t) => t.pinned).length;
                const min = active.pinned ? 0 : pinned;
                const max = active.pinned ? pinned - 1 : tabs.length - 1;
                const index = Math.max(min, Math.min(max, active.index + delta));
                if (index !== active.index) await browser.tabs.move(active.id, { index });
              };

              const openClipboard = async (newTab = false) => {
                const text = (await navigator.clipboard.readText()).trim();
                if (!text) return;

                if (text.includes("://")) {
                  if (newTab) await browser.tabs.create({ url: text });
                  else await browser.tabs.update({ url: text });
                  return;
                }

                if (newTab) {
                  const tab = await browser.tabs.create({ active: true });
                  await browser.search.search({ query: text, tabId: tab.id });
                } else {
                  await browser.search.search({ query: text });
                }
              };

              const insertMode = () => glide.excmds.execute("mode_change insert");

              const urlBar = async (keys: string[]) => {
                for (const k of keys) await glide.keys.send(k, { skip_mappings: true });
                await insertMode();
              };

              const yank = async (
                get: (t: { url?: string; title?: string }) => string | undefined,
              ) => {
                const tab = await glide.tabs.active();
                const val = tab && get(tab);
                if (!val) return;
                await navigator.clipboard.writeText(val);
                notify(`Yanked: $\{val}`);
              };

              //  Keymaps
              const keymaps: Array<
                [
                  Parameters<typeof glide.keymaps.set>[0],
                  string,
                  Parameters<typeof glide.keymaps.set>[2],
                  string,
                ]
              > = [
                ["normal", "<leader>r", "config_reload", "Reload config"],
                ["normal", "<leader><space>", "commandline_show", "Show commandline"],

                // Navigation & Caret
                ["normal", "h", "caret_move left", "Caret left"],
                ["normal", "l", "caret_move right", "Caret right"],
                ["normal", "j", "caret_move down", "Caret down"],
                ["normal", "k", "caret_move up", "Caret up"],
                ["normal", "H", "back", "Back"],
                ["normal", "L", "forward", "Forward"],
                ["normal", "r", "reload", "Reload"],
                ["normal", "R", "reload_hard", "Reload (hard)"],

                // URL & Hints
                ["normal", "o", () => urlBar(["<C-l>", "<Backspace>"]), "Open URL bar"],
                [
                  "normal",
                  "O",
                  async () => {
                    await browser.tabs.create({ active: true });
                    await urlBar(["<C-l>"]);
                  },
                  "Open URL bar in new tab",
                ],
                ["normal", "go", () => urlBar(["<C-l>", "<Right>"]), "Edit current URL"],
                ["normal", "f", "hint", "Open hint"],
                ["normal", "F", "hint --action=newtab-click", "Hint in new tab"],
                ["normal", "<A-f>", "hint --location=browser-ui", "Hint browser UI"],
                ["normal", "gi", "focusinput last", "Focus last input"],
                ["normal", "b", () => urlBar(["<C-l>", "* "]), "Search bookmarks"],

                // Tabs
                ["normal", "d", "tab_close", "Close tab"],
                ["normal", "u", "tab_reopen", "Reopen tab"],
                ["normal", "J", "tab_next", "Next tab"],
                ["normal", "K", "tab_prev", "Prev tab"],
                ["normal", "gt", "commandline_show tab ", "Switch tab"],
                ["normal", "gp", "tab_pin_toggle", "Pin/unpin tab"],
                ["normal", "gC", "tab_duplicate", "Duplicate tab"],
                ["normal", "<A-k>", () => moveTab(-1), "Move tab left"],
                ["normal", "<A-j>", () => moveTab(1), "Move tab right"],
                [
                  "normal",
                  "m",
                  async () => {
                    const tab = await glide.tabs.active();
                    if (tab?.id != null)
                      await browser.tabs.update(tab.id, { muted: !tab.mutedInfo?.muted });
                  },
                  "Toggle mute",
                ],
                [
                  "normal",
                  "co",
                  async () => {
                    const tabs = await browser.tabs.query({ currentWindow: true });
                    const ids = tabs
                      .filter((t) => !t.active && !t.pinned && t.id != null)
                      .map((t) => t.id!);
                    if (ids.length) await browser.tabs.remove(ids);
                  },
                  "Close other tabs",
                ],

                // Yank & Paste
                ["normal", "yy", () => yank((t) => t.url), "Yank URL"],
                ["normal", "yt", () => yank((t) => t.title), "Yank title"],
                [
                  "normal",
                  "pp",
                  () => openClipboard(false),
                  "Open clipboard URL/search in current tab",
                ],
                [
                  "normal",
                  "pP",
                  () => openClipboard(true),
                  "Open clipboard URL/search in new tab",
                ],

                // Find & Modes
                ["normal", "/", () => glide.findbar.open(), "Find"],
                ["normal", "n", () => glide.findbar.next_match(), "Next match"],
                ["normal", "N", () => glide.findbar.previous_match(), "Prev match"],
                ["normal", ":", "commandline_show", "Command line"],
                ["command", "<Esc>", "commandline_toggle", "Close command line"],
                ["command", "<Down>", "commandline_focus_next", "Next completion"],
                ["command", "<Up>", "commandline_focus_back", "Prev completion"],
                ["command", "<Enter>", "commandline_accept", "Accept"],
                [
                  ["normal", "insert", "visual"],
                  "<S-Esc>",
                  "mode_change ignore",
                  "Ignore mode",
                ],
                ["ignore", "<S-Esc>", "mode_change normal", "Exit ignore"],
                [
                  "insert",
                  "<Esc>",
                  async () => {
                    await glide.excmds.execute("blur");
                    await glide.excmds.execute("blur");
                    await glide.findbar.close();
                  },
                  "Blur & exit insert",
                ],
              ];

              for (const [mode, lhs, rhs, description] of keymaps)
                glide.keymaps.set(mode, lhs, rhs, { description });

              // Theme
              const applyTheme = () => {
                browser.theme.update({
                  colors: {
                    frame: "${colors.base00}",
                    frame_inactive: "${colors.base00}",
                    tab_background_text: "${colors.base04}",
                    tab_selected: "${colors.base01}",
                    tab_text: "${colors.base05}",
                    tab_line: "${colors.base0D}",
                    tab_loading: "${colors.base0D}",
                    toolbar: "${colors.base01}",
                    toolbar_text: "${colors.base05}",
                    toolbar_field: "${colors.base00}",
                    toolbar_field_text: "${colors.base05}",
                    toolbar_field_border: "${colors.base02}",
                    toolbar_field_focus: "${colors.base00}",
                    toolbar_field_text_focus: "${colors.base05}",
                    toolbar_field_border_focus: "${colors.base0D}",
                    toolbar_field_highlight: "${colors.base02}",
                    toolbar_field_highlight_text: "${colors.base05}",
                    toolbar_top_separator: "${colors.base02}",
                    toolbar_bottom_separator: "${colors.base02}",
                    toolbar_vertical_separator: "${colors.base02}",
                    icons: "${colors.base04}",
                    icons_attention: "${colors.base0A}",
                    button_background_hover: "${colors.base02}",
                    button_background_active: "${colors.base03}",
                    popup: "${colors.base01}",
                    popup_text: "${colors.base05}",
                    popup_border: "${colors.base02}",
                    popup_highlight: "${colors.base02}",
                    popup_highlight_text: "${colors.base05}",
                    sidebar: "${colors.base00}",
                    sidebar_text: "${colors.base05}",
                    sidebar_border: "${colors.base02}",
                    sidebar_highlight: "${colors.base02}",
                    sidebar_highlight_text: "${colors.base05}",
                    ntp_background: "${colors.base00}",
                    ntp_text: "${colors.base05}",
                  },
                });

                glide.styles.add(
                  css`
                    :root {
                      --glide-bg: ${colors.base00};
                      --glide-fg: ${colors.base05};
                      --glide-status-border: 1px ${colors.base02} solid;

                      --glide-mode-hint: ${colors.base0A};
                      --glide-mode-normal: ${colors.base0D};
                      --glide-mode-insert: ${colors.base0B};
                      --glide-mode-visual: ${colors.base0E};
                      --glide-mode-ignore: ${colors.base04};
                      --glide-mode-command: ${colors.base08};
                      --glide-mode-op-pending: ${colors.base0C};
                      --glide-fallback-mode: ${colors.base05};

                      --glide-search-highlight-color: ${colors.base0A};

                      --glide-hintspan-fg: ${colors.base0E};
                      --glide-hintspan-bg: ${colors.base00};
                      --glide-hintspan-border-color: ${colors.base09};
                      --glide-hintspan-js-background: ${colors.base03};
                      --glide-hint-active-fg: ${colors.base0E};
                      --glide-hint-active-bg: ${colors.base00};
                      --glide-hint-active-outline: 0px solid ${colors.base0D};
                      --glide-hint-bg: ${colors.base00};
                      --glide-hint-outline: 0px solid ${colors.base09};
                      --glide-hint-color: ${colors.base04};
                      --glide-hint-border: 2px solid ${colors.base01};
                      --glide-hint-background: ${colors.base00};

                      --glide-cmdl-bg: ${colors.base00};
                      --glide-cmdl-fg: ${colors.base05};
                      --glide-cmplt-fg: ${colors.base05};
                      --glide-cmplt-bg: ${colors.base00};
                      --glide-cmplt-border-top: 1px solid ${colors.base02};

                      --glide-header-first-bg: ${colors.base01};
                      --glide-header-second-bg: ${colors.base01};
                      --glide-header-third-bg: ${colors.base01};
                      --glide-header-border-bottom: 1px solid ${colors.base02};

                      --glide-url-fg: ${colors.base0B};
                      --glide-of-fg: ${colors.base05};
                      --glide-of-bg: ${colors.base02};
                      --glide-highlight-box-bg: ${colors.base01};

                      --glide-container-color-blue: ${colors.base0D};
                      --glide-container-color-turquoise: ${colors.base0C};
                      --glide-container-color-green: ${colors.base0B};
                      --glide-container-color-yellow: ${colors.base0A};
                      --glide-container-color-orange: ${colors.base09};
                      --glide-container-color-red: ${colors.base08};
                      --glide-container-color-pink: ${colors.base0E};
                      --glide-container-color-purple: ${colors.base0E};
                    }
                  `,
                  { id: "colors-glide-vars" },
                );
              };

              glide.autocmds.create("ConfigLoaded", async () => {
                getNotifyStack();
                applyTheme();
                await glide.excmds.execute("mode_change normal");
                await glide.keys.send("<Esc><Esc>", { skip_mappings: true });
              });
            '';

          "glide/tsconfig.json".text = builtins.toJSON {
            "$schema" = "https://json.schemastore.org/tsconfig";
            exclude = [ "node_modules" ];
            compilerOptions = {
              types = [
                "./glide.d.ts"
              ];

              lib = [
                "DOM"
                "DOM.Iterable"
                "DOM.AsyncIterable"
                "ESNext"
              ];

              allowJs = true;
              erasableSyntaxOnly = true;
              moduleDetection = "force";
              module = "esnext";
              noEmit = true;
              noErrorTruncation = true;
              noImplicitAny = true;
              noImplicitOverride = true;
              noImplicitThis = true;
              noPropertyAccessFromIndexSignature = true;
              noUncheckedIndexedAccess = true;
              skipLibCheck = true;
              strictBindCallApply = true;
              strictFunctionTypes = true;
              strictNullChecks = true;
              strictPropertyInitialization = true;
              strict = true;
              target = "esnext";
            };
          };
        };
      };
  };
}
