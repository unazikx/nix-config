{
  ...
}:

{
  zen.programs.desktop.umbriel.rules = {
    homeManagerNixos =
      {
        lib,
        ...
      }:
      {
        programs.umbriel.settings = {
          window_rule =
            {
              exact = [
                {
                  match.layout = "stacking";
                  title_bar = "on";
                }
                {
                  match.is_dialog = true;
                  title_bar_buttons = [ "close" ];
                }
                {
                  match.app_id = "^dev.noctalia.Noctalia$";
                  default_floating = true;
                  # default_size = [
                  #   1020
                  #   900
                  # ];
                }
                {
                  match.app_id = "^dev.noctalia.UmbrielSharePicker$";
                  default_floating = true;
                  # default_size = [
                  #   800
                  #   600
                  # ];
                }
                {
                  match.title = "^(Picture-in-Picture|Picture in picture)$";
                  default_floating = true;
                  default_maximize = false;
                  default_pinned = true;
                  default_position = {
                    x = 20;
                    y = 20;
                    anchor = "bottom_right";
                  };
                }
                {
                  match.title = "^notificationtoasts_.+_desktop";
                  default_focused = false;
                  default_pinned = true;
                  default_position = {
                    x = 0;
                    y = 0;
                    anchor = "bottom_right";
                  };
                }
              ];

              workspaces = [
                {
                  match.app_id =
                    [
                      "vimma-vimma"
                      "org.qutebrowser.qutebrowser"
                    ]
                    |> lib.concatStringsSep "|";
                  default_workspace = 2;
                }
                {
                  match.app_id =
                    [
                      "spotify"
                      "spotifast"
                    ]
                    |> lib.concatStringsSep "|";
                  default_workspace = 3;
                }
                {
                  match.app_id =
                    [
                      "com.ayugram.desktop"
                      "io.github.tdesktop_x64.TDesktop"
                    ]
                    |> lib.concatStringsSep "|";
                  default_workspace = 4;
                }
                {
                  match.app_id = "steam";
                  default_workspace = 5;
                }
                {
                  match = {
                    app_id = "steam";
                    title = "Friends List";
                  };
                  default_scrolling_extent = 0.3;
                  default_workspace = 5;
                }
              ];
            }
            |> lib.attrValues
            |> lib.flatten;

          layer_rule = [
            {
              match.namespace = "^noctalia-panel";
              blur_ignore_alpha = 1;
            }
            {
              match.namespace = "^noctalia-osd";
              blur_ignore_alpha = 1;
            }
          ];
        };
      };
  };
}
