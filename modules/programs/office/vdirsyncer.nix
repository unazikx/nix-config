{
  ...
}:

{
  zen.programs.office.vdirsyncer = {
    homeManagerNixos =
      {
        ...
      }:
      {
        programs.vdirsyncer.enable = true;
        services.vdirsyncer.enable = true;
      };
  };
}
