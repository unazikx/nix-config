{
  zen,
  ...
}:

{
  zen.programs.gui.easy-effects = {
    description = ''
      used for sound perfecting
      especcialy on my ThinkpadT14
      just cool

      used old...gtk version
      cause qt isnt cool
    '';

    includes = [
      zen.custom.easy-effects
      zen.programs.gui.easy-effects.perfectEQ
      zen.programs.gui.easy-effects.thinkpadT14
    ];

    homeManagerNixos =
      {
        inputs,
        pkgs,
        ...
      }:
      {
        services.easyeffects = {
          enable = true;
          package = pkgs.easyeffects;
        };

        nixpkgs.overlays = [
          (inputs.nixpkgs-multiverse.lib.pinOverlay {
            pins.easyeffects = "7.2.5"; # last gtk
          })
        ];
      };
  };
}
