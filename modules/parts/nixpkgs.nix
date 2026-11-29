{
  self,
  inputs,
  ...
}:

{
  flake-file.inputs = {
    # keep-sorted start block=yes newline_separated=yes
    nixpkgs-stable = {
      url = "channel:nixos-26.05";
    };

    nixpkgs-unstable = {
      url = "channel:nixos-unstable";
    };
    # keep-sorted end
  };

  flake-file.tack = {
    allFollow = {
      nixpkgs = [
        "nixpkgs"
        "nixpkgs-stable"
        "nixpkgs-unstable"
      ];
      flake-parts = "flake-parts";
      home-manager = "home-manager";
      nixpkgs-lib = "nixpkgs";
    };

    shortcuts = {
      channel = "https://channels.nixos.org/{path}/nixexprs.tar.xz";
    };
  };

  zen.flake-system.default = {
    overlays =
      {
        ...
      }:
      {
        nixpkgs-branches = (
          _final: _prev:
          let
            build = rev: import rev _final._branch-config;
          in
          {
            _master = build inputs.nixpkgs-master;
            _stable = build inputs.nixpkgs-stable;
            _unstable = build inputs.nixpkgs-unstable;

            _branch-config = {
              inherit (_final)
                system
                ;
              config = {
                inherit (_prev.config)
                  allowBroken
                  allowInsecure
                  allowUnfree
                  ;
              };
            };
          }
        );
      };

    root-system =
      {
        ...
      }:
      {
        overlayPkgs = [
          self.overlays.nixpkgs-branches
        ];
      };
  };
}
