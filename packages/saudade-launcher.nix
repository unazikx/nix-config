{
  appimageTools,
  fetchurl,
  stdenv,
  lib,
}:

appimageTools.wrapAppImage (_final: {
  pname = "saudade-launcher";
  version = "1.3.9";

  src =
    {
      x86_64-linux = fetchurl {
        url = "https://storage.clo.ru/launcher-update/stable/SaudadeLauncher-${_final.version}-latest-linux-x86_64.AppImage";
        hash = "sha256-+9jhZXXI20od/1VZdX8U0UZkaG7oQKc0bfIbdEWbqjM=";
      };
    }
    ."${stdenv.hostPlatform.system}" or (throw "Unsupported system: ${stdenv.hostPlatform.system}");

  contents = appimageTools.extract {
    inherit (_final)
      pname
      version
      src
      ;
  };

  extraInstallCommands =
    # bash
    ''
      # install -Dm444 ${_final.contents}/in.suyogtandel.picoforge.desktop -t $out/share/applications
      # cp -r ${_final.contents}/usr/share/icons $out/share
    '';

  passthru.skipUpdate = true;

  meta = {
    description = "Launcher for accesing to Saudade Studio modpacks";
    # идея ебаное говно буду честен, просто пиздец, разрабы говна поели, нахуя если есть у меня призма, то нахуй мне еще один недоланчер навайбкоженый за 3 вечера Васяном
    # не, честно, идите вы нахуй
    homepage = "https://saudade-studio.ru/download";
    license = lib.licenses.unfree;
    mainProgram = "saudade-launcher";
  };
})
