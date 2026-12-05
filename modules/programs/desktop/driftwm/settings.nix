{
  ...
}:

{
  zen.programs.desktop.driftwm.settings = {
    homeManagerNixos =
      {
        config,
        ...
      }:
      let
        colors = config.lib.stylix.colors.withHashtag;
        fonts = config.stylix.fonts;
      in
      {
        wayland.windowManager.driftwm.settings = {
          focus_follows_mouse = true;

          window_placement = "auto";
          focus_placement = "center";

          session = {
            suspend_on_close = false;

            restore_bookmarks = false;
            restore_camera = true;
            restore_windows = false;
          };

          input = {
            keyboard = {
              layout = "us,ru";
              options = "grp:caps_toggle";
            };

            mouse = {
              accel_profile = "adaptive";
            };
          };

          zoom = {
            step = 1.5;
            reset_on_new_window = true;
            reset_on_activation = true;
          };

          snap = {
            corners = true;
            centers = true;
          };

          navigation = {
            bookmarks = { };
          };

          cursor = {
            inactive_opacity = 0.5;
          };

          decorations = {
            default_mode = "minimal";

            bg_color = colors.base00;
            fg_color = colors.base05;
            border_color = colors.base01;
            border_color_focused = colors.base0E;

            corner_radius = 14;
            border_width = 3;
            title_bar_height = 25;
            shadow = true;

            font = fonts.sansSerif.name;
            title_align = "left";
          };

          background = {
            type = "wallpaper";
            path = config.stylix.image;
          };

          mouse = {
            resize_on_border = false;

            decoration_resize_snapped = false;
            decoration_fit_snapped = false;
          };
        };
      };
  };
}
