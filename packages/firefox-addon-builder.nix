# buildFirefoxXpiAddon
{
  fetchurl,
  stdenv,
  lib,
}:

lib.makeOverridable (
  {
    pname,
    version,
    addonId,
    url ? "",
    urls ? [ ],
    sha256 ? throw "Addon needs sha256",
    meta,
    passthru ? { }, # for the future github xpi
    ...
  }@args:
  stdenv.mkDerivation (
    args
    // {
      name = "${pname}-${version}";

      src = fetchurl {
        inherit
          url
          urls
          sha256
          ;
      };

      preferLocalBuild = true;
      allowSubstitutes = true;

      passthru = passthru // {
        inherit
          addonId
          ;
      };

      buildCommand = ''
        dst="$out/share/mozilla/extensions/{ec8030f7-c20a-464f-9b0e-13a3a9e97384}"
        mkdir -p "$dst"
        install -v -m644 "$src" "$dst/${addonId}.xpi"
      '';

      inherit
        meta
        ;
    }
  )
)
