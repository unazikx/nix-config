{
  zen,
  ...
}:

{
  flake-file.inputs = {
    # keep-sorted start block=yes newline_separated=yes
    helix-plugins-nix = {
      type = "github";
      owner = "maxschipper";
      repo = "helix-plugins-nix";
      group = "media";
    };
    # keep-sorted end
  };

  zen.programs.editors.helix.steelix = {
    includes = [
      zen.programs.editors.helix
    ];

    homeManagerNixos =
      {
        inputs,
        inputs',
        pkgs,
        ...
      }:
      let
        plugins = inputs'.helix-plugins-nix.packages;
      in
      {
        imports = [
          inputs.helix-plugins-nix.homeManagerModules.default
        ];

        programs.helix = {
          package = pkgs.steelix;

          plugins = [
            # keep-sorted start block=yes
            plugins.devicons-hx
            plugins.notify-hx
            plugins.who-hx
            # keep-sorted end
          ];
        };

        xdg.configFile = {
          "helix/helix.scm".text =
            # scm
            ''
              (require "helix/editor.scm")
              (require "helix/components.scm")
            '';

          "helix/init.scm".text =
            # scm
            ''
              (require "who/who.scm")
            '';
        };
      };
  };
}
