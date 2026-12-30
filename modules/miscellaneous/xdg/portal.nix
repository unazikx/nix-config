{
  ...
}:

{
  zen.miscellaneous.xdg.portal = {
    nixos =
      {
        ...
      }:
      {
        xdg.portal = {
          enable = true;
        };
      };

    homeManagerNixos =
      {
        ...
      }:
      {
        xdg.portal = {
          enable = true;
        };
      };
  };
}
