buildFirefoxXpiAddon:

{
  "bitwarden-password-manager" = buildFirefoxXpiAddon {
    pname = "bitwarden-password-manager";
    version = "2026.11.0";
    addonId = "{446900e4-71c2-419f-a6a7-df9c091e268b}";
    url = "https://addons.mozilla.org/firefox/downloads/file/5278513/bitwarden_password_manager-2026.11.0.xpi";
    sha256 = "607d6433d9de151a4c51135ad9e70882460d0e0493a9b585f15a9848d5f10b97";
    passthru.skipUpdate = true;
    meta = { };
  };

  "darkreader" = buildFirefoxXpiAddon {
    pname = "darkreader";
    version = "4.9.137";
    addonId = "addon@darkreader.org";
    url = "https://addons.mozilla.org/firefox/downloads/file/5370005/darkreader-4.9.137.xpi";
    sha256 = "3706da506ffde8c9f1d4da6bf75b63652d2a2745a597675a598a2e01c397fe3d";
    passthru.skipUpdate = true;
    meta = { };
  };

  "hdrezka-grabber" = buildFirefoxXpiAddon {
    pname = "hdrezka-grabber";
    version = "1.0.2.83";
    addonId = "{aa263073-4f7e-476a-abc7-21aa4f680d86}";
    url = "https://addons.mozilla.org/firefox/downloads/file/4765237/hdrezka_grabber-1.0.2.83.xpi";
    sha256 = "9e8f5cbe4fd4f0b71ecb7a9155ebe56948f60abad882b3e7f8a09d48c9458e78";
    passthru.skipUpdate = true;
    meta = { };
  };

  "ipfs-companion" = buildFirefoxXpiAddon {
    pname = "ipfs-companion";
    version = "3.4.0";
    addonId = "ipfs-firefox-addon@lidel.org";
    url = "https://addons.mozilla.org/firefox/downloads/file/4912161/ipfs_companion-3.4.0.xpi";
    sha256 = "2bb5e807643b337e15a9e79ac8be2625332c8260e508f4ddd86b0ac29e9f9d51";
    passthru.skipUpdate = true;
    meta = { };
  };

  "keepassxc-browser" = buildFirefoxXpiAddon {
    pname = "keepassxc-browser";
    version = "1.10.4.1";
    addonId = "keepassxc-browser@keepassxc.org";
    url = "https://addons.mozilla.org/firefox/downloads/file/5078406/keepassxc_browser-1.10.4.1.xpi";
    sha256 = "ae41157a3f017b0773abba2097d5b0056241631d0a38ad36d68d0b24b1a409c1";
    passthru.skipUpdate = true;
    meta = { };
  };

  "libredirect" = buildFirefoxXpiAddon {
    pname = "libredirect";
    version = "3.5.1";
    addonId = "7esoorv3@alefvanoon.anonaddy.me";
    url = "https://addons.mozilla.org/firefox/downloads/file/5207393/libredirect-3.5.1.xpi";
    sha256 = "cd0796cbcaf9f7eb2643e9b937dc735526605e6eae925eda2a28b2e703bff234";
    passthru.skipUpdate = true;
    meta = { };
  };

  "mal-sync" = buildFirefoxXpiAddon {
    pname = "mal-sync";
    version = "0.13.0";
    addonId = "{c84d89d9-a826-4015-957b-affebd9eb603}";
    url = "https://addons.mozilla.org/firefox/downloads/file/5211961/mal_sync-0.13.0.xpi";
    sha256 = "fc249ab022b91f08846be13d5ff7a12178f293db158bdb37365194296a92b88f";
    passthru.skipUpdate = true;
    meta = { };
  };

  "protondb-for-steam" = buildFirefoxXpiAddon {
    pname = "protondb-for-steam";
    version = "2.3.1";
    addonId = "{30280527-c46c-4e03-bb16-2e3ed94fa57c}";
    url = "https://addons.mozilla.org/firefox/downloads/file/5021069/protondb_for_steam-2.3.1.xpi";
    sha256 = "9b31b0ea189b909fe52513e91f210d45b366817a966c9512784fbbd97bec7acc";
    passthru.skipUpdate = true;
    meta = { };
  };

  "redirectnixwiki" = buildFirefoxXpiAddon {
    pname = "redirectnixwiki";
    version = "1.0";
    addonId = "redirect-nix-wiki@undesided.me";
    url = "https://addons.mozilla.org/firefox/downloads/file/4373121/redirectnixwiki-1.0.xpi";
    sha256 = "ca09df5c8bf96d6ed34ee8753decef188099ab77c2490f86ee172545236fd03f";
    passthru.skipUpdate = true;
    meta = { };
  };

  "sponsorblock" = buildFirefoxXpiAddon {
    pname = "sponsorblock";
    version = "6.1.7";
    addonId = "sponsorBlocker@ajay.app";
    url = "https://addons.mozilla.org/firefox/downloads/file/4897574/sponsorblock-6.1.7.xpi";
    sha256 = "0d50e1632c6f15ee15a543e670e1c572974605a5c02622916e08e026803df83f";
    passthru.skipUpdate = true;
    meta = { };
  };

  "steam-database" = buildFirefoxXpiAddon {
    pname = "steam-database";
    version = "4.39";
    addonId = "firefox-extension@steamdb.info";
    url = "https://addons.mozilla.org/firefox/downloads/file/5365830/steam_database-4.39.xpi";
    sha256 = "7325f043584f3b180d290c060416c3614ddb9487fc5a65c1363fd38c5d88cad0";
    passthru.skipUpdate = true;
    meta = { };
  };

  "styl-us" = buildFirefoxXpiAddon {
    pname = "styl-us";
    version = "2.4.19";
    addonId = "{7a7a4a92-a2a0-41d1-9fd7-1e92480d612d}";
    url = "https://addons.mozilla.org/firefox/downloads/file/5307848/styl_us-2.4.19.xpi";
    sha256 = "3261b7482ff352783138221387ad9495b3d8d3ddb90ccb99454a0fcd3f47941f";
    passthru.skipUpdate = true;
    meta = { };
  };

  "torrserver-adder" = buildFirefoxXpiAddon {
    pname = "torrserver-adder";
    version = "2.0.8";
    addonId = "84z74tXJKt8OUrTD@TSA";
    url = "https://addons.mozilla.org/firefox/downloads/file/5285368/torrserver_adder-2.0.8.xpi";
    sha256 = "00696eec6cef7f48f121b78dd76560e2182d6bf834c05b2c039c0bd3287a509d";
    passthru.skipUpdate = true;
    meta = { };
  };

  "traduzir-paginas-web" = buildFirefoxXpiAddon {
    pname = "traduzir-paginas-web";
    version = "10.2.1.0";
    addonId = "{036a55b4-5e72-4d05-a06c-cba2dfcc134a}";
    url = "https://addons.mozilla.org/firefox/downloads/file/4962745/traduzir_paginas_web-10.2.1.0.xpi";
    sha256 = "67f4b90279426590ccf88f85aef14509948b4e661682d938a93c0bcce94c523b";
    passthru.skipUpdate = true;
    meta = { };
  };

  "ublock-origin" = buildFirefoxXpiAddon {
    pname = "ublock-origin";
    version = "1.77.4";
    addonId = "uBlock0@raymondhill.net";
    url = "https://addons.mozilla.org/firefox/downloads/file/5316374/ublock_origin-1.77.4.xpi";
    sha256 = "5ffd52b863d5a02a639423e90252f7a7f8866c5599e360970f4d1f69dfc4b74a";
    passthru.skipUpdate = true;
    meta = { };
  };

  "vicinae" = buildFirefoxXpiAddon {
    pname = "vicinae";
    version = "1.2.0";
    addonId = "firefox@vicinae.com";
    url = "https://addons.mozilla.org/firefox/downloads/file/5224510/vicinae-1.2.0.xpi";
    sha256 = "a0ef790a2d1e749510ab953e65b34a8e8e04244cc4f84e47d0028882872b2280";
    passthru.skipUpdate = true;
    meta = { };
  };

  "voice-over-translation" = buildFirefoxXpiAddon {
    pname = "voice-over-translation";
    version = "1.12.10";
    addonId = "vot-ext-store@firefox";
    url = "https://addons.mozilla.org/firefox/downloads/file/5291049/voice_over_translation-1.12.10.xpi";
    sha256 = "c16dbdc9379c5dde2c04740568272f9acc8d2d498a458992ee1b937c16b8ac24";
    passthru.skipUpdate = true;
    meta = { };
  };

  "youtube-addon" = buildFirefoxXpiAddon {
    pname = "youtube-addon";
    version = "4.2402";
    addonId = "{3c6bf0cc-3ae2-42fb-9993-0d33104fdcaf}";
    url = "https://addons.mozilla.org/firefox/downloads/file/5201248/youtube_addon-4.2402.xpi";
    sha256 = "2fad9d5e3248e448eddbe8bf19f1aa08e59a37aeb14c4c92f0cd44410758c360";
    passthru.skipUpdate = true;
    meta = { };
  };

}
