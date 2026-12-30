{
  ...
}:

{
  zen.programs.cli.rezka-fzf = {
    description = ''
      simple rezka client
      for viewing series and movies via mpv
    '';

    homeManagerNixos =
      {
        self',
        ...
      }:
      {
        home.packages = [
          self'.packages.hdrezka-client
        ];
      };
  };
}
