{
  inputs,
  zen,
  ...
}:

{
  flake-file.inputs = {
    # keep-sorted start block=yes newline_separated=yes
    erosanix = {
      type = "github";
      owner = "emmanuelrosa";
      repo = "erosanix";
      group = "games";
    };
    # keep-sorted end
  };

  zen.games.windows-apps = {
    nixos =
      {
        inputs',
        ...
      }:
      {
        environment.systemPackages = [
          inputs'.erosanix.packages.winerun-wineWow64-base-vulkan
        ];
      };

    root-system =
      {
        system,
        ...
      }:
      {
        overlayPkgs = [
          (_new: _prev: {
            mkWindowsApp = inputs.erosanix.lib.${system}.mkWindowsApp;
            mkWindowsAppNoCC = inputs.erosanix.lib.${system}.mkWindowsAppNoCC;
            erosanixLib = inputs.erosanix.lib.${system};
          })
        ];
      };
  };

  zen.flake-system.default = {
    includes = [ zen.games.windows-apps ];
  };
}
