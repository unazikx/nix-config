{
  ...
}:

{
  zen.programs.desktop.driftwm.rules = {
    homeManagerNixos =
      {
        ...
      }:
      {
        wayland.windowManager.driftwm.settings = {
          window_rules = [
            {
              app_id = "*";
              size = [
                1800
                1000
              ];
            }
            {
              app_id = "steam";
              title = "/^notificationtoasts_\\d+_desktop$/";
              pinned_to_screen = true;
              position = [
                1000
                (-800)
              ];
            }
          ];
        };
      };
  };
}
