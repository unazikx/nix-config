{
  zen,
  ...
}:

{
  zen.hardware.mounting = {
    description = ''
      tools for seamless drives mounting
      default to /media/drive-name
    '';

    nixos =
      {
        pkgs,
        ...
      }:
      {
        services = {
          gvfs.enable = true;

          udisks2 = {
            enable = true;

            mountOnMedia = true;
          };
        };

        systemd.user.services = {
          gvfs-daemon.path = [ pkgs.wsdd ];
        };
      };

    homeManagerNixos =
      {
        user,
        ...
      }:
      {
        services.udiskie = {
          enable = true;

          settings = {
            program_options = {
              tray = true;
              menu = "flat";
              notify = true;
              file_manager =
                if (user.hasAspect zen.programs.gui.ski) then
                  "ski"
                else if (user.hasAspect zen.programs.gui.nemo) then
                  "nemo"
                else
                  throw "Import file-manager";
            };
          };
        };
      };
  };
}
