{
  ...
}:

{
  zen.styles.qt = {
    homeManagerNixos =
      {
        ...
      }:
      {
        stylix.targets = {
          qt.standardDialogs = "xdgdesktopportal";
        };
      };
  };
}
