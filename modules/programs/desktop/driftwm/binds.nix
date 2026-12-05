{
  zen,
  ...
}:

{
  zen.programs.desktop.driftwm.binds = {
    homeManagerNixos =
      {
        pkgs,
        lib,
        config,
        host,
        user,
        ...
      }:
      let
        cfg = config.wayland.windowManager.driftwm;
      in
      {
        wayland.windowManager.driftwm.settings = {
          env = {
            TERMINAL =
              if (user.hasAspect zen.programs.terminal.foot) then "footclient" else (lib.getExe pkgs.foot);
          };

          mod_key = "super";

          keybindings = lib.mkMerge [
            (
              {
                "q" = "close-window";
                "grave" = "quit";

                "return" = "exec-terminal";

                "f" = "toggle-fullscreen";
                "p" = "toggle-pin-to-screen";
                "space" = "center-window";

                "m" = "fit-window-snapped";
                "d" = "fill-window";
                "shift+d" = "fit-window";

                "up" = "focus-nearest up";
                "down" = "focus-nearest down";
                "left" = "focus-nearest left";
                "right" = "focus-nearest right";

                "shift+up" = "pan-viewport up";
                "shift+down" = "pan-viewport down";
                "shift+left" = "pan-viewport left";
                "shift+right" = "pan-viewport right";

                "alt+up" = "move-to-snap up";
                "alt+down" = "move-to-snap down";
                "alt+left" = "move-to-snap left";
                "alt+right" = "move-to-snap right";

                "alt+shift+up" = "nudge-window up";
                "alt+shift+down" = "nudge-window down";
                "alt+shift+left" = "nudge-window left";
                "alt+shift+right" = "nudge-window right";

                "ctrl+up" = "grow-window up";
                "ctrl+down" = "grow-window down";
                "ctrl+left" = "grow-window left";
                "ctrl+right" = "grow-window right";

                "ctrl+shift+up" = "shrink-window up";
                "ctrl+shift+down" = "shrink-window down";
                "ctrl+shift+left" = "shrink-window left";
                "ctrl+shift+right" = "shrink-window right";

                "r" = "zoom-reset";
                "e" = "zoom-to-fit";
                "shift+e" = "zoom-to-fit-snapped";
                "equal" = "zoom-in";
                "minus" = "zoom-out";

                "1" = "go-to-bookmark 1";
                "2" = "go-to-bookmark 2";
                "3" = "go-to-bookmark 3";
                "4" = "go-to-bookmark 4";
                "5" = "go-to-bookmark 5";
                "6" = "go-to-bookmark 6";
                "7" = "go-to-bookmark 7";
                "8" = "go-to-bookmark 8";
                "9" = "go-to-bookmark 9";

                "shift+1" = "set-bookmark 1";
                "shift+2" = "set-bookmark 2";
                "shift+3" = "set-bookmark 3";
                "shift+4" = "set-bookmark 4";
                "shift+5" = "set-bookmark 5";
                "shift+6" = "set-bookmark 6";
                "shift+7" = "set-bookmark 7";
                "shift+8" = "set-bookmark 8";
                "shift+9" = "set-bookmark 9";

                "ctrl+print" =
                  "spawn ${lib.getExe cfg.package} msg screenshot window -o - | ${lib.getExe' pkgs.wl-clipboard "wl-copy"}";
              }
              |> lib.concatMapAttrs (
                key: command: {
                  "mod+${key}" = command;
                }
              )
            )

            (lib.mkIf (user.hasAspect zen.programs.desktop.noctalia) (
              {
                "print" = "screenshot-region";
                "shift+print" = "screenshot-fullscreen";
                "alt+print" = "screenshot-annotate";
                # below

                "mod+tab" = "panel-toggle launcher";
                "mod+alt+space" = "dock-toggle";

                "mod+a" = "annotate";
                "mod+shift+a" = "caffeine-toggle";

                "mod+w" = "window-switcher";

                "mod+z" = "panel-toggle clipboard";
                "mod+shift+z" = "panel-toggle launcher /emo";

                "mod+backspace" = "session lock";
                "mod+escape" = "panel-toggle session";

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
                  "${key}" = "spawn noctalia msg ${command}";
                  "XF86AudioMicMute" = "spawn ${pkgs.writeShellScript "mic-mute-led" ''
                    noctalia msg mic-mute
                    IS_MUTED=$(wpctl get-volume @DEFAULT_AUDIO_SOURCE@ | grep -q '\[MUTED\]' && echo "1" || echo "0")
                    ${lib.getExe pkgs.brightnessctl} -d platform::micmute set "$IS_MUTED"
                  ''}";
                }
              )
            ))

            (lib.mkIf (user.hasAspect zen.games.heronite) (
              {
                "mod+shift+tab" = "heronite --quick-launch";
              }
              |> lib.concatMapAttrs (
                key: command: {
                  "${key}" = "spawn ${command}";
                }
              )
            ))

            (lib.mkIf (host.hasAspect zen.hardware.brightness) (
              {
                "mod+prior" = "ddcutil setvcp 10 + 10";
                "mod+next" = "ddcutil setvcp 10 - 10";
              }
              |> lib.concatMapAttrs (
                key: command: {
                  "${key}" = "spawn ${command}";
                }
              )
            ))
          ];

          mouse = {
            on-window = {
              "mod+middle" = "pan-viewport";
              "mod+right" = "resize-window";
              "mod+left" = "move-window";
            };

            on-canvas = {
              "left" = "pan-viewport";
              "middle" = "pan-viewport";
              "wheel-scroll" = "zoom";
              "trackpad-scroll" = "pan-viewport";
            };

            anywhere = {
              "mod+middle" = "pan-viewport";
              "mod+wheel-scroll" = "zoom";
            };
          };

          bindings.disable_defaults = [
            "gestures"
            "keys"
            "mouse"
            "touch"
          ];
        };
      };
  };
}
