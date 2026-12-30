{
  zen,
  ...
}:

{
  zen.programs.cli.monitor = {
    description = ''
      monitor system status
      CPU, RAM, NETWWORK, GPU...
    '';

    meta = {
      btop = pkgs: pkgs.btop;
    };

    nixos =
      {
        pkgs,
        lib,
        ...
      }:
      let
        meta = zen.programs.cli.monitor.meta;
      in
      {
        security.wrappers.btop = {
          owner = "root";
          group = "root";
          capabilities =
            [
              "cap_perfmon"
              "cap_sys_admin"
              "cap_net_raw+ep"
            ]
            |> lib.concatStringsSep ",";
          source = lib.getExe (pkgs |> meta.btop);
        };
      };

    homeManagerNixos =
      {
        pkgs,
        ...
      }:
      let
        meta = zen.programs.cli.monitor.meta;
      in
      {
        home.packages = [
          pkgs.nvtop
        ];

        programs.btop = {
          enable = true;

          package = pkgs |> meta.btop;

          settings = {
            update_ms = 100;
            theme_background = true;
            vim_keys = true;
            rounded_corners = true;
          };
        };
      };
  };
}
