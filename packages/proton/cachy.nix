{
  proton-cachyos-bin,
}:

proton-cachyos-bin.overrideAttrs (
  _final: _prev: {
    userSettings = {
      PROTON_USE_WOW64 = toString 1;
      COPYPREFIX = toString 1;
      SteamDeck = toString 1;
    };

    steamDisplayName = "Proton-Cachy";

    pname = "proton-cachy-bin-patched";

    postFixup = ''
      patch -d "$steamcompattool" -p1 < ${./decrease-prefix-size.patch}
    '';

    passthru.skipUpdate = true;

    allowSubstitutes = false;
    preferLocalBuild = true;
  }
)
