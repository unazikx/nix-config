{
  inputs,
  config,
  ...
}:

{
  flake-file.inputs = {
    # keep-sorted start block=yes newline_separated=yes
    flake-file = {
      type = "github";
      owner = "mistyttm";
      repo = "flake-file";
      ref = "tack-additions";
      group = "core";
    };
    # keep-sorted end
  };

  imports = [
    inputs.flake-file.flakeModules.tack
    inputs.flake-file.flakeModules.lon
  ];

  flake-file = {
    do-not-edit = "";

    outputs =
      # nix
      ''
        inputs:
        (inputs.flake-parts.lib.mkFlake
          {
            inherit inputs;
          }
          (
            [
              ./configurations
              ./modules
            ]
            |> inputs.import-tree
          )
        )
      '';

    nixConfig = {
      accept-flake-config = true;
      warn-dirty = false;
      extra-experimental-features = [
        "flakes"
        "nix-command"
        "pipe-operators"
      ];
    };

    style = {
      sep.inputs = "
          \n
        ";

      sortPriority = {
        flake = [
          "description"
          "inputs"
          "outputs"
          "nixConfig"
        ];
      };
    };
  };

  zen.flake-parts.default = {
    packages =
      {
        pkgs,
        ...
      }:
      {
        write-tack = config.flake-file.apps.write-tack pkgs;
        write-lon = config.flake-file.apps.write-lon pkgs;
      };
  };
}
