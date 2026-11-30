{
  gamemode,
  mangohud,
  proton-ge-bin,
  writeShellScript,
  lib,
}:

let
  # https://github.com/barsikus007/config/commit/baaf620a4b8d35999ec9ac663de0987dd95b5a82
  dispatcher = writeShellScript "proton-dispatcher" ''
    DIR="$(dirname "$(readlink -f "$0")")"
    exec ${lib.getExe gamemode} ${lib.getExe mangohud} "$DIR/proton-real" "$@"
  '';
in

proton-ge-bin.overrideAttrs {
  userSettings = {
    PROTON_USE_WOW64 = toString 1;
    COPYPREFIX = toString 1;
    SteamDeck = toString 1;
  };

  pname = "proton-ge-bin-patched";

  postFixup = ''
    patch -d "$steamcompattool" -p1 < ${./decrease-prefix-size.patch}
    mv $steamcompattool/proton $steamcompattool/proton-real
    install -Dm775 ${dispatcher} $steamcompattool/proton
  '';

  passthru.skipUpdate = true;

  allowSubstitutes = false;
  preferLocalBuild = true;
}
