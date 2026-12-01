{
  zen,
  ...
}:

{
  den.hosts.spaceship = {
    system = "x86_64-linux";
    class = "nixos";

    isInstaller = true;
  };

  zen.hosts.spaceship = {
    includes = [
      # keep-sorted start block=yes
      zen.hardware.networking.dns-malw-link
      zen.hardware.security.yubikey
      zen.miscellaneous.nix.substituters
      # keep-sorted end
    ];

    nixos =
      {
        inputs,
        pkgs,
        config,
        ...
      }:
      {
        imports = [
          "${inputs.nixpkgs}/nixos/modules/installer/cd-dvd/installation-cd-minimal.nix"
        ];

        programs.fish = {
          enable = true;
        };

        environment.systemPackages = [
          pkgs.disko
          pkgs.helix
          pkgs.sops
        ];

        networking.nameservers = [
          "1.1.1.1"
          "8.8.8.8"
          "84.21.189.133"
          "83.220.169.155"
        ];

        users.defaultUserShell = config.programs.fish.package;

        nix.settings.extra-experimental-features = [
          "flakes"
          "nix-command"
          "pipe-operators"
        ];

        isoImage.squashfsCompression = "zstd -b 32768";
      };
  };
}
