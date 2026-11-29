{
  inputs,
  ...
}:

{
  flake-file.inputs = {
    # keep-sorted start block=yes newline_separated=yes
    devshells = {
      type = "github";
      owner = "numtide";
      repo = "devshell";
      group = "core";
    };

    nix-wrapper-modules = {
      type = "github";
      owner = "nix-community";
      repo = "nix-wrapper-modules";
      group = "core";
    };
    # keep-sorted end
  };

  imports = [
    inputs.devshells.flakeModule
    inputs.nix-wrapper-modules.flakeModules.wrappers
  ];
}
