{
  zen,
  ...
}:

{
  zen.miscellaneous.xdg = {
    includes = [
      zen.miscellaneous.xdg.mime
      zen.miscellaneous.xdg.portal
      zen.miscellaneous.xdg.terminal
      zen.miscellaneous.xdg.user-dirs
    ];

    homeManagerNixos =
      {
        ...
      }:
      {
        xdg.enable = true;
      };
  };
}
