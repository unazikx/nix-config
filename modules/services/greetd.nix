{
  ...
}:

{
  zen.services.greetd = {
    description = ''
      selector for DE and WM
      change user and shutdown/reboot
    '';

    nixos =
      {
        pkgs,
        lib,
        config,
        ...
      }:
      let
        toml = pkgs.formats.toml { };
      in
      {
        services.greetd = {
          enable = true;

          useTextGreeter = true;
          greeterManagesPlymouth = true;

          settings = {
            default_session.command =
              let
                desktops = config.services.displayManager.sessionData.desktops;
              in
              lib.mkDefault "${lib.getExe pkgs.tuigreet} --config ${
                {
                  session = {
                    sessions_dirs = "${desktops}/share/wayland-sessions" |> lib.singleton;
                    xsessions_dirs = "${desktops}/share/xsessions" |> lib.singleton;
                  };

                  display = {
                    show_time = true;
                    time_format = "%H:%M %Y-%m-%d";

                    show_title = true;
                    align_greeting = "center";
                  };

                  remember = {
                    username = true;
                    session = true;
                    user_session = true;
                  };

                  secret = {
                    mode = "characters";
                    characters = "*";
                  };

                  theme = {
                    border = "white";
                    text = "white";
                    prompt = "white";
                    time = "white";
                    action = "white";
                    button = "white";
                    container = "darkgrey";
                    input = "white";
                  };
                }
                |> toml.generate "tuigreet-config.toml"
              }";
          };
        };

        security.pam.services = {
          greetd.fprintAuth = true;
          greetd.u2fAuth = true;
        };
      };
  };
}
