args:

let
  inputs = (import ./.tack) // {
    self = args.self // {
      inherit inputs;
    };
  };
in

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
