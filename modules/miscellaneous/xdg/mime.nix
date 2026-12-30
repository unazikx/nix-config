{
  ...
}:

{
  zen.miscellaneous.xdg.mime = {
    homeManagerNixos =
      {
        ...
      }:
      {
        xdg = {
          mime.enable = true;

          mimeApps = {
            enable = true;
          };

          configFile."mimeapps.list" = {
            force = true;
          };
        };
      };
  };
}
