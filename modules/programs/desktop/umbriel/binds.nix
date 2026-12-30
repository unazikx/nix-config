{
  zen,
  ...
}:

{
  zen.programs.desktop.umbriel.binds = {
    homeManagerNixos =
      {
        pkgs,
        lib,
        host,
        user,
        ...
      }:
      let
        meta = zen.programs.desktop.umbriel.meta;

        norepeat = action: {
          inherit
            action
            ;
          repeat = false;
        };

        cooldown = action: cooldown_ms: {
          inherit
            action
            cooldown_ms
            ;
        };
      in
      {
        programs.umbriel.settings = {
          general.mod_key = "Super";

          keybinds = lib.mkMerge [
            (
              (
                {
                  "Q" = "window-close";
                  "Grave" = "session-quit";

                  "MouseMiddle" = "layout-scroll-drag";
                  "WheelUp" = cooldown "workspace-previous" 150;
                  "WheelDown" = cooldown "workspace-next" 150;

                  "Space" = norepeat "overview-toggle";
                  "Shift+Space" = norepeat "column-center";
                  "Alt+Space" = norepeat "overview-toggle spread";

                  "T" = "window-toggle-floating";
                  "P" = "window-toggle-pinned";

                  "F" = norepeat "window-toggle-fullscreen";
                  "Shift+F" = norepeat "window-toggle-maximize";

                  "Shift+Next" = "window-move-to-workspace-next";
                  "Shift+Prior" = "window-move-to-workspace-previous";
                  "Shift+Down" = "window-move-to-workspace-next";
                  "Shift+Up" = "window-move-to-workspace-previous";

                  "J" = "workspace-next";
                  "K" = "workspace-previous";
                  "Down" = "workspace-next";
                  "Up" = "workspace-previous";

                  "L" = "window-focus-next";
                  "H" = "window-focus-previous";
                  "Right" = "window-focus-next";
                  "Left" = "window-focus-previous";

                  "Shift+L" = "window-swap-next";
                  "Shift+H" = "window-swap-previous";
                  "Shift+Right" = "window-swap-next";
                  "Shift+Left" = "window-swap-previous";

                  "Minus" = "window-modify-primary-extent -0.1";
                  "Equal" = "window-modify-primary-extent +0.1";
                  "Shift+Minus" = "window-modify-secondary-extent -0.1";
                  "Shift+Equal" = "window-modify-secondary-extent +0.1";

                  "R" = norepeat "window-cycle-primary-extent";
                  "Shift+R" = norepeat "window-cycle-secondary-extent";
                }
                // (lib.genAttrs (map (n: toString n) (lib.range 1 meta.workspaceCount)) (
                  n: "workspace-switch --index ${n}"
                ))
                // (lib.listToAttrs (
                  map (n: {
                    name = "Shift+${toString n}";
                    value = "window-move-to-workspace --index ${toString n}";
                  }) (lib.range 1 meta.workspaceCount)
                ))
              )
              |> lib.concatMapAttrs (
                key: command: {
                  "Mod+${key}" = command;
                }
              )
            )

            (
              {
                "Return" = "footclient";
              }
              |> lib.concatMapAttrs (
                key: command: {
                  "Mod+${key}" = "spawn ${command}";
                  "Mod+Shift+${key}" = "spawn-floating ${command}";
                }
              )
            )

            # noctalia integration
            # ^^^ https://docs.noctalia.dev/umbriel/keybinds/?section=example-noctalia-shell-integration#example-noctalia-shell-integration
            (lib.mkIf (user.hasAspect zen.programs.desktop.noctalia) (
              {
                "Print" = "screenshot-region";
                "Shift+Print" = "screenshot-fullscreen";
                "Alt+Print" = "screenshot-annotate";

                "Mod+Tab" = "panel-toggle launcher";

                "Mod+A" = "annotate";
                "Mod+Shift+A" = "caffeine-toggle ";

                "Mod+W" = "window-switcher";

                "Mod+Z" = "panel-toggle clipboard";
                "Mod+Shift+Z" = "panel-toggle launcher /emo";

                "Mod+Backspace" = "session lock";
                "Mod+Escape" = "panel-toggle session";

                "XF86AudioMute" = "volume-mute";
                # below
                "XF86AudioRaiseVolume" = "volume-up 10";
                "XF86AudioLowerVolume" = "volume-down 10";
                "Shift+XF86AudioRaiseVolume" = "mic-volume-up 10";
                "Shift+XF86AudioLowerVolume" = "mic-volume-down 10";
                "Alt+XF86AudioRaiseVolume" = "media volume-up 10";
                "Alt+XF86AudioLowerVolume" = "media volume-down 10";

                "XF86AudioPlay" = "media toggle";
                "XF86AudioPrev" = "media previous";
                "XF86AudioNext" = "media next";
                "Shift+XF86AudioPrev" = "media volume-down 10";
                "Shift+XF86AudioNext" = "media volume-up 10";

                "XF86MonBrightnessUp" = "brightness-up 10";
                "XF86MonBrightnessDown" = "brightness-down 10";
                "Shift+XF86MonBrightnessUp" = "keyboard-backlight-up";
                "Shift+XF86MonBrightnessDown" = "keyboard-backlight-down";

                "XF86Display" = "dpms-off";
                "Shift+XF86Display" = "annotate";

                "XF86NotificationCenter" = "notification-invoke-latest";
                "Shift+XF86NotificationCenter" = "notification-dnd-toggle";
              }
              |> lib.concatMapAttrs (
                key: command: {
                  "${key}" = norepeat "spawn noctalia msg ${command}";
                  "XF86AudioMicMute" = norepeat "spawn ${pkgs.writeShellScript "mic-mute-led" ''
                    noctalia msg mic-mute
                    IS_MUTED=$(wpctl get-volume @DEFAULT_AUDIO_SOURCE@ | grep -q '\[MUTED\]' && echo "1" || echo "0")
                    ${lib.getExe pkgs.brightnessctl} -d platform::micmute set "$IS_MUTED"
                  ''}";
                }
              )
            ))

            (lib.mkIf (user.hasAspect zen.games.heronite) (
              {
                "Mod+Shift+Tab" = "heronite --quick-launch";
              }
              |> lib.concatMapAttrs (
                key: command: {
                  "${key}" = norepeat "spawn ${command}";
                }
              )
            ))

            (lib.mkIf (host.hasAspect zen.hardware.brightness) (
              {
                "Mod+Prior" = "ddcutil setvcp 10 + 10";
                "Mod+Next" = "ddcutil setvcp 10 - 10";
              }
              |> lib.concatMapAttrs (
                key: command: {
                  "${key}" = norepeat "spawn ${command}";
                }
              )
            ))
          ];

          hot_corners = {
            bottom_left = {
              enabled = true;
              delay_ms = 500;
              action = "overview-open";
            };
          };
        };
      };
  };
}
