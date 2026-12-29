{
  ...
}:

{
  flake-file.inputs = {
    # keep-sorted start block=yes newline_separated=yes
    dns-malw-link = {
      type = "github";
      owner = "immalware";
      repo = "dns.malw.link";
      group = "network";
      flake = false;
    };
    # keep-sorted end
  };

  zen.hardware.networking.dns-malw-link = {
    description = ''
      modified dns malw link hosts file

      use module like:
      (zen.networking.hosts [ "api.github.com" ])
    '';

    nixos =
      {
        inputs,
        pkgs,
        lib,
        ...
      }:
      {
        networking.hostFiles =
          (pkgs.runCommandLocal "dns-malw-link-hosts.txt"
            {
              source = "${inputs.dns-malw-link}/hosts";

              meta = {
                description = "DNS-server + SNI-proxy thats bypass blocks";
                homepage = "https://github.com/ImMALWARE/dns.malw.link";
                license = lib.licenses.mit;
              };
            }
            ''
              sed ${
                [
                  "api.github.com"

                  "api.spotify.com"
                  "login5.spotify.com"
                  "encore.scdn.co"
                  "gew1-spclient.spotify.com"
                  "spclient.wg.spotify.com"
                  "api-partner.spotify.com"
                  "www.spotify.com"
                  "accounts.spotify.com"
                  "open.spotify.com"
                  "accounts.scdn.co"
                  "gew1-dealer.spotify.com"
                  "www-growth.scdn.co"
                ]
                |> map (domain: " -e'/.*${lib.escapeRegex domain}.*/d'")
                |> lib.concatStringsSep " "
              } $source > $out
            ''
          )
          |> lib.singleton;

        # networking.hostFiles = "${inputs.dns-malw-link}/hosts" |> lib.singleton;
      };
  };
}
