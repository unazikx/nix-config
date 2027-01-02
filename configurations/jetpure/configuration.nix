{
  den,
  zen,
  ...
}:

{
  den.hosts.jetpure = {
    system = "x86_64-linux";
    class = "nixos";

    isInstaller = false;
    flakeDir = toString /etc/nixos;
    mainUser = "nixzoid";

    device = toString /dev/disk/by-id/ata-KINGSTON_SA400S37240G_50026B72828C9A2D;
    # https://www.kingston.com/en/ssd/a400-solid-state-drive

    users.nixzoid = {
      classes = [ "homeManager" ];

      shell = "fish";
    };
  };

  zen.hosts.jetpure = {
    includes = [
      # keep-sorted start block=yes
      zen.games.xbox.driver
      zen.hardware.boot.systemd-boot
      zen.hardware.brightness
      zen.hardware.compression.zram
      zen.hardware.cpu-gpu
      zen.hardware.mounting
      zen.hardware.networking.dns-malw-link
      zen.hardware.printing
      zen.hardware.security.yubikey
      zen.miscellaneous.disko
      zen.miscellaneous.home-manager
      zen.miscellaneous.minimal
      zen.miscellaneous.nix
      zen.miscellaneous.nix.substituters
      zen.miscellaneous.nixpkgs-multiverse
      zen.miscellaneous.nur
      zen.miscellaneous.time
      zen.miscellaneous.version
      zen.programs.cli.nh
      zen.programs.cli.rusted-tools
      zen.secrets.nix-secrets
      zen.services.caddy
      zen.services.greetd
      zen.services.proxy-suite.warp
      zen.services.proxy-suite.zapret2
      zen.services.qbittorrent
      zen.services.tailscale
      zen.services.torrserver
      zen.services.vaultwarden
      zen.styles.stylix
      zen.suites.hardware
      zen.suites.media
      # keep-sorted end
    ];
  };

  zen.users.nixzoid = {
    includes = [
      # keep-sorted start
      den.batteries.primary-user
      # zen.games.cordial # url errors
      zen.games.gale
      zen.games.heroic
      zen.games.heronite
      zen.games.hytale
      zen.games.minecraft.prismlauncher
      zen.games.minecraft.xmcl
      zen.games.srb2
      zen.games.steam
      zen.games.supertuxkart
      zen.hardware.virtualization.winapps
      zen.miscellaneous.bookmarks
      zen.miscellaneous.canvas-commons
      zen.miscellaneous.nix
      zen.miscellaneous.users
      zen.miscellaneous.users.accounts
      zen.miscellaneous.xdg
      zen.programs.cli.appimage
      zen.programs.cli.fastfetch
      zen.programs.cli.gdu
      zen.programs.cli.git
      zen.programs.cli.handlr
      zen.programs.cli.monitor
      zen.programs.cli.rbw
      zen.programs.cli.rezka-fzf
      zen.programs.cli.ssh
      zen.programs.cli.yazi
      zen.programs.cli.ytsub
      zen.programs.desktop.umbriel
      zen.programs.desktop.wayswitch
      zen.programs.editors.helix.steelix
      zen.programs.editors.obsidian.personal
      zen.programs.gui._64gram
      zen.programs.gui.easy-effects
      zen.programs.gui.firefox.glide-browser
      zen.programs.gui.firefox.vimma-browser
      zen.programs.gui.obs-studio
      zen.programs.gui.qutebrowser
      zen.programs.gui.ski
      zen.programs.gui.spotifast
      zen.programs.gui.throne
      zen.programs.gui.yapfast
      zen.programs.office.artcraft
      zen.programs.office.blender
      zen.programs.office.calendar
      zen.programs.office.email
      zen.programs.office.zathura
      zen.programs.terminal.fish
      zen.programs.terminal.translate-shell
      zen.programs.terminal.trash
      zen.programs.terminal.zoxide
      zen.services.playerctld
      zen.suites.theming
      # keep-sorted end
    ];
  };
}
