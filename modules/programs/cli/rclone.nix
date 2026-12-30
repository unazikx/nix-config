{
  ...
}:

{
  zen.programs.cli.rclone = {
    description = ''
      remote files and drives downloader
      and syncer
    '';

    homeManagerNixos =
      {
        ...
      }:
      {
        programs.rclone = {
          enable = true;
        };
      };
  };
}
