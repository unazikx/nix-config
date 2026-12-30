{
  ...
}:

{
  zen.miscellaneous.tack = {
    nixos =
      {
        pkgs,
        ...
      }:
      {
        environment.systemPackages = [
          pkgs.tack
        ];
      };

    homeManagerNixos =
      {
        pkgs,
        ...
      }:
      {
        home.packages = [
          pkgs.tack
        ];
      };
  };
}
