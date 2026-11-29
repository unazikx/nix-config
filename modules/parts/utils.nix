{
  ...
}:

{
  flake-file.inputs = {
    # keep-sorted start block=yes newline_separated=yes
    flake-compat = {
      type = "github";
      owner = "nixos";
      repo = "flake-compat";
      group = "core";
    };

    flake-utils = {
      type = "github";
      owner = "numtide";
      repo = "flake-utils";
      group = "core";
    };

    nix-math = {
      type = "github";
      owner = "xddxdd";
      repo = "nix-math";
      group = "misc";
    };

    nixos-hardware = {
      type = "github";
      owner = "nixos";
      repo = "nixos-hardware";
      group = "core";
    };
    # keep-sorted end
  };

  flake-file.tack = {
    allFollow = {
      flake-compat = "flake-compat";
      flake-utils = "flake-utils";
    };

    shorturls = {
      channel = "https://channels.nixos.org/{path}/nixexprs.tar.xz";
    };
  };
}
