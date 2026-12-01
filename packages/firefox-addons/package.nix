{
  firefox-addon-builder,
}:

let
  buildFirefoxXpiAddon = firefox-addon-builder;
in

import ./output.nix buildFirefoxXpiAddon
