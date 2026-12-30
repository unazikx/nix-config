{
  ...
}:

{
  zen.programs.cli.nh = {
    description = ''
      good? ye im gooner
    '';

    nixos =
      {
        host,
        ...
      }:
      {
        programs.nh = {
          enable = true;
          flake = host.flakeDir;
        };
      };

    homeManagerNixos =
      {
        host,
        ...
      }:
      {
        programs.nh = {
          enable = true;
          flake = host.flakeDir;
        };
      };
  };
}
