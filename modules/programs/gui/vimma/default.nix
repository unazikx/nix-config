{
  zen,
  ...
}:

{
  zen.programs.gui.vimma-browser = {
    description = ''
      firefox based browser with vi keys
    '';

    includes = [
      zen.custom.vimma
      zen.programs.gui.vimma-browser.extensions
      zen.programs.gui.vimma-browser.policies
      zen.programs.gui.vimma-browser.profiles
      zen.programs.gui.vimma-browser.settings
    ];

    homeManagerNixos =
      {
        self',
        lib,
        config,
        ...
      }:
      let
        cfg = config.programs.vimma-browser;
      in
      {
        programs.vimma-browser = {
          enable = true;
          package = self'.packages.vimma.override {
            extraPolicies = cfg.policies;
          };
        };

        xdg.mimeApps = {
          defaultApplicationPackages = cfg.package |> lib.singleton;
        };
      };
  };
}
