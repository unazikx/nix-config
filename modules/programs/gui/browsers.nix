{
  ...
}:

{
  zen.programs.gui.browsers = {
    description = ''
      attr set of meta info for browsers:
        - qutebrowser
        - librewolf
        - vimma (soon...)
    '';

    meta = {
      defaultSearch = {
        qute = "googles";
        furry = "google.com";
      };

      search = {
        # keep-sorted start
        anilist = "anilist.co/search?search";
        github = "github.com/search?q";
        googles = "google.com/search?q";
        nixpkgs = "search.nixos.org/packages?channel=unstable&query";
        youtube = "www.youtube.com/results?search_query";
        # keep-sorted end
      };

      bookmarks = {
        # ai and search
        forget = "4get.ca";
        google = "www.google.com";
        ddg = "duckduckgo.com";

        googleAi = "www.google.com/aimode";
        chatGpt = "chatgpt.com";
        deekpeek = "chat.deepseek.com";

        # nix
        github = "github.com";
        nixpkgs = "search.nixos.org/packages?channel=unstable";
        nixSearch = "nixsearch.thekoppe.com";
        nixosWiki = "wiki.nixos.org";
        prTracker = "nixpk.gs/pr-tracker.html";
        noogle = "noogle.dev";

        # social
        youtube = "www.youtube.com";
        gmail = "mail.google.com";
        dvach = "2ch.su";

        # media, anime etc
        anilist = "anilist.co";
        anichart = "anichart.net";
        anilibria = "anilibria.top";
        animeGo = "animego.club/index";
        yummyAnime = "yummy-anime.org";

        # torrents
        rutracker = "rutracker.org";
        broTorrent = "brotorrent.net";
        smallGames = "small-games.info";
        tuttop = "tuttop.com";
        freeTP = "freetp.org";

        # games
        modrinth = "modrinth.com";
        mineWiki = "ru.minecraft.wiki";
        steamDB = "steamdb.info";
        steamPeek = "steampeek.hu";
        protonDB = "protondb.com";
        gogDB = "www.gogdb.org";
        egsDB = "egdata.app";

        # tools
        tinyASR = "dkaraush.github.io/tinyasr/web";
        tinyTranslate = "dkaraush.github.io/tinytranslate/web";
      };
    };
  };
}
