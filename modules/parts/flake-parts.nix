{
  inputs,
  ...
}:

{
  flake-file.inputs = {
    # keep-sorted start block=yes newline_separated=yes
    flake-parts = {
      type = "github";
      owner = "hercules-ci";
      repo = "flake-parts";
      group = "core";
    };
    # keep-sorted end
  };

  flake-file.tack = {
    allFollow = {
      flake-parts = "flake-parts";
    };
  };

  imports = [
    inputs.flake-parts.flakeModules.modules
  ];
}
