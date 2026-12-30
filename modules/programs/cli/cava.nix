{
  ...
}:

{
  zen.programs.cli.cava = {
    description = ''
      just audio visualizer
    '';

    homeManagerNixos =
      {
        ...
      }:
      {
        programs.cava.enable = true;

        stylix.targets = {
          cava.rainbow.enable = true;
        };
      };
  };
}
