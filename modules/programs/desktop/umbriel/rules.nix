{
  ...
}:

{
  zen.programs.desktop.umbriel.rules = {
    homeManager =
      {
        lib,
        ...
      }:
      {
        programs.umbriel.settings = {
          window_rule =
            {
              exact = [
                # {
                #   match.layout = "stacking";
                #   title_bar = "on";
                # }
                {
                  match.is_focused = false;
                  opacity = 0.85;
                }
                {
                  blur = true;
                  blur_optimized = false;
                  default_focused = false;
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
                  default_position = {
                    x = 20;
                    y = 20;
                    anchor = "bottom_right";
                  };
                }
                {
                  match.title = "^notificationtoasts_.+_desktop";
                  default_position = {
                    x = 0;
                    y = 0;
                    anchor = "bottom_right";
                  };
                  default_focused = false;
                  default_pinned = true;
                }
                {
                  match.app_id = "ski-chooser";
                  default_floating_size = {
                    width = 6;
                    height = 7;
                  };
                }
              ];

              workspaces = [
                {
                  match.app_id = "org.qutebrowser.qutebrowser";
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
        };
      };
  };
}
