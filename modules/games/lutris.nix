{
  ...
}:

{
  zen.games.lutris = {
    description = ''
      collection of launchers
      and oldest launcher for wine
    '';

    homeManagerNixos =
      {
        self',
        config,
        ...
      }:
      {
        programs.lutris = {
          enable = true;

          defaultWinePackage = self'.packages.proton-ge;

          protonPackages = [
            config.programs.lutris.defaultWinePackage
          ];
        };
      };
  };
}
