{
  zen,
  ...
}:

{
  flake-file.inputs = {
    # keep-sorted start block=yes newline_separated=yes
    nix-bwrapper = {
      type = "github";
      owner = "naxdy";
      repo = "nix-bwrapper";
      group = "core";
    };
    # keep-sorted end
  };

  zen.hardware.security.bwrapper = {
    root-system =
      {
        inputs,
        ...
      }:
      {
        overlayPkgs = [
          inputs.nix-bwrapper.overlays.default
        ];
      };
  };

  zen.flake-system.default = {
    includes = [ zen.miscellaneous.nur ];
  };
}
