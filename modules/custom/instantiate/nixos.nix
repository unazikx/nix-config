{
  self,
  inputs,
  zen,
  ...
}:

{
  den.schema.host.imports = [
    (
      {
        lib,
        config,
        host,
        ...
      }:
      lib.mkIf (config.class == "nixos") {
        aspect = zen.hosts.${host.hostName};

        instantiate =
          {
            modules,
            ...
          }:
          inputs.nixpkgs.lib.nixosSystem {
            inherit
              modules
              ;

            specialArgs = {
              inherit
                self
                inputs
                ;
            };
          };
      }
    )
  ];
}
