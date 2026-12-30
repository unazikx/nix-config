{
  ...
}:

{
  zen.programs.editors.opencode.superpowers = {
    homeManagerNixos =
      {
        ...
      }:
      {
        programs.opencode = {
          settings = {
            plugin = [ "superpowers@git+https://github.com/obra/superpowers.git" ];
          };
        };
      };
  };
}
