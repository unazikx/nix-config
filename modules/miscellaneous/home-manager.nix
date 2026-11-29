{
  self,
  inputs,
  ...
}:

{
  flake-file.inputs = {
    # keep-sorted start block=yes newline_separated=yes
    home-manager = {
      type = "github";
      owner = "nix-community";
      repo = "home-manager";
      group = "core";
    };
    # keep-sorted end
  };

  flake-file.tack = {
    allFollow = {
      home-manager = "home-manager";
    };
  };

  zen.miscellaneous.home-manager = {
    os =
      {
        ...
      }:
      {
        home-manager.extraSpecialArgs = {
          inherit
            self
            inputs
            ;
        };
      };
  };
}
