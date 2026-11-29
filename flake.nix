{
  outputs =
    _args:
    let
      inputs = (import ./.tack) // {
        self = _args.self // {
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
    );
}
