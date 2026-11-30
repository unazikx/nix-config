{
  fetchurl,
  libreoffice-stable,
  makeDesktopItem,
  md2pdf,
  symlinkJoin,
  writeShellApplication,
  zathura,
  lib,
}:

let
  zareadScript = writeShellApplication {
    name = "zaread";

    runtimeInputs = [
      libreoffice-stable
      md2pdf
      zathura
    ];

    text = lib.readFile (fetchurl {
      url = "https://raw.githubusercontent.com/paoloap/zaread/035b476f8a64627f047f710bb04cadb3aa696b4d/zaread";
      sha256 = "sha256-naZG3YJSTlqt9t1RzIcDtzga5wnMwkNqnBnmJ7rqxY8=";
    });

    derivationArgs = {
      allowSubstitutes = false;
      preferLocalBuild = true;
    };

    meta = {
      description = "Lightweight MS Office file reader via zathura";
      homepage = "https://github.com/paoloap/zaread";
      license = lib.licenses.gpl3;
      mainProgram = "zaread";
    };
  };

  desktopItem = makeDesktopItem {
    name = "zaread";
    desktopName = "zaread";

    comment = "Lightweight MS Office file reader via zathura";

    exec = "zaread %U";
    icon = "org.pwmt.zathura";

    terminal = false;
    noDisplay = true;

    categories = [
      "Office"
      "Viewer"
    ];

    mimeTypes = [
      "application/pdf"
      "application/epub+zip"
      "application/vnd.openxmlformats-officedocument.wordprocessingml.document"
      "application/vnd.openxmlformats-officedocument.spreadsheetml.sheet"
      "application/vnd.openxmlformats-officedocument.presentationml.presentation"
      "application/msword"
      "application/vnd.ms-excel"
      "application/vnd.ms-powerpoint"
      "application/vnd.oasis.opendocument.text"
      "application/vnd.oasis.opendocument.spreadsheet"
      "application/vnd.oasis.opendocument.presentation"
      "application/vnd.ms-excel.sheet.macroEnabled.12"
      "application/vnd.ms-excel.sheet.binary.macroEnabled.12"
      "application/vnd.ms-word.document.macroEnabled.12"
      "application/vnd.ms-powerpoint.presentation.macroEnabled.12"
      "application/vnd.openxmlformats-officedocument.presentationml.slideshow"
      "application/vnd.openxmlformats-officedocument.wordprocessingml.template"
      "text/rtf"
      "text/csv"
      "application/x-mobipocket-ebook"
      "text/markdown"
    ];
  };
in

symlinkJoin {
  name = "zaread";

  paths = [
    zareadScript
    desktopItem
  ];

  passthru.skipUpdate = true;

  meta = {
    description = "Lightweight MS Office file reader via zathura";
    homepage = "https://github.com/paoloap/zaread";
    license = lib.licenses.gpl3;
    mainProgram = "zaread";
  };
}
