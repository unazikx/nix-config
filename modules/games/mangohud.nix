{
  ...
}:

{
  zen.games.mangohud = {
    description = ''
      hud for fps, gpu, cpu and ram
      monitoring in games and apps
    '';

    homeManagerNixos =
      {
        ...
      }:
      {
        programs.mangohud = {
          enable = true;

          settings = {
            vsync = 0;
            round_corners = 12;
          };
        };
      };
  };
}
