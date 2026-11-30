{
  fetchurl,
  nix-update-script,
  suwayomi-server,
  temurin-jre-bin-21,
}:

(suwayomi-server.override {
  jdk21_headless = temurin-jre-bin-21;
}).overrideAttrs
  (
    _final: _prev: {
      version = "2.4.2373";

      src = fetchurl {
        url = "https://github.com/Suwayomi/Suwayomi-Server/releases/download/v${_final.version}/Suwayomi-Server-v${_final.version}.jar";
        hash = "sha256-3QXVI8x4W3rPkMn+rAvITFPV+zr1qyozZTZG4gduUhc=";
      };

      passthru.updateScript = nix-update-script { };
    }
  )
