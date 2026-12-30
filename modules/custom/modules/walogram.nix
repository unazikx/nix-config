{
  zen.custom.walogram = {
    homeManagerNixos =
      {
        inputs,
        pkgs,
        lib,
        config,
        ...
      }:
      {
        imports = lib.singleton (
          import "${inputs.stylix}/stylix/mk-target.nix"
            {
              name = "walogram";
              humanName = "walogram";
            }
            {
              options = {
                package = lib.mkPackageOption pkgs "walogram" {
                  nullable = true;
                };
              };

              config = [
                ({ cfg, colors }: {
                  home.activation = {
                    walogram =
                      lib.hm.dag.entryAfter
                        [
                          "writeBoundary"
                        ]
                        "run ${
                          lib.getExe (
                            cfg.package.override {
                              outputDir = config.xdg.cacheHome;
                              colors = colors.withHashtag;
                            }
                          )
                        }";
                  };
                })
              ];
            }
        );
      };
  };
}
