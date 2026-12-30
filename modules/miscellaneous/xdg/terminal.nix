{
  ...
}:

{
  zen.miscellaneous.xdg.terminal = {
    homeManagerNixos =
      {
        pkgs,
        ...
      }:
      {
        xdg.terminal-exec = {
          enable = true;
          package = pkgs.xdg-terminal-exec;
        };
      };
  };
}
