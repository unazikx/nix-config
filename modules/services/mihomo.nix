{
  zen,
  ...
}:

{
  zen.services.mihomo = {
    description = ''
      clash subs for daemon without gui
    '';

    includes = [
      zen.services.proxy-suite
    ];

    nixos =
      {
        pkgs,
        config,
        ...
      }:
      {
        services.mihomo = {
          enable = true;
          tunMode = false;

          webui = pkgs.metacubexd;
          extraOpts = "-ext-ctl 127.0.0.1:9091";

          configFile = config.security.nix-secrets.secrets."proxy-clash".path;
        };

        services.proxy-suite = {
          proxy = {
            enable = true;
            backend = "sing-box";

            outbounds = [
              {
                tag = "clash";
                url = "socks5://127.0.0.1:1984";
              }
            ];
          };

          perAppRouting = {
            enable = true;
            tun.enable = true;

            profiles = [
              {
                name = "clash";
                route = "tun";
                outbound = "clash";
              }
            ];
          };
        };

        security.nix-secrets.secrets = {
          "proxy-clash" = {
            mode = "0444";
          };
        };
      };
  };
}
