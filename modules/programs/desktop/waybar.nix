{
  ...
}:

{
  zen.programs.desktop.waybar = {
    description = ''
      just simple bar for you
      nothing garbage
    '';

    homeManagerNixos =
      {
        ...
      }:
      {
        programs.waybar = {
          enable = true;
          systemd.enable = true;
        };

        stylix.targets = {
          waybar = {
            enableLeftBackColors = true;
            enableCenterBackColors = true;
            enableRightBackColors = true;
          };
        };
      };
  };
}
