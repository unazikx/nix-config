{
  ...
}:

{
  zen.programs.terminal.translate-shell = {
    description = ''
      > trans "FUCK NIXOS"
               Нахуй Никсос

      p.s. trans is transgender?
    '';

    homeManagerNixos =
      {
        ...
      }:
      {
        programs.translate-shell = {
          enable = true;

          settings = {
            engine = "google";

            brief = true;
            show-original = false;

            hl = "en";
            tl = [ "ru" ];

            # keep-sorted start block=yes
            chr-source-seperator = "═";
            chr-target-seperator = "─";
            fmt-languages = "[ %s → %t ]";
            fmt-prompt = "%s> ";
            fmt-welcome-message = "Translate Shell";
            fmt-welcome-submessage = "(:q to quit)";
            sgr-alternatives-original = [
              "blue"
              "bold"
            ];
            sgr-alternatives-translations = "magenta";
            sgr-alternatives-translations-item = [
              "white"
              "bold"
            ];
            sgr-brief-translation = [
              "white"
              "bold"
            ];
            sgr-brief-translation-phonetics = [
              "white"
              "bold"
            ];
            sgr-dictionary-explanation = "magenta";
            sgr-dictionary-explanation-item = [
              "blue"
              "bold"
            ];
            sgr-dictionary-word = [
              "white"
              "bold"
            ];
            sgr-dictionary-word-class = "magenta";
            sgr-languages = "magenta";
            sgr-languages-sl = [
              "blue"
              "bold"
            ];
            sgr-languages-tl = [
              "white"
              "bold"
            ];
            sgr-original = [ "green" ];
            sgr-original-dictionary-detailed-example = [
              "blue"
              "bold"
            ];
            sgr-original-dictionary-detailed-explanation = [
              "white"
              "bold"
            ];
            sgr-original-dictionary-detailed-synonyms = "magenta";
            sgr-original-dictionary-detailed-synonyms-item = [
              "blue"
              "bold"
            ];
            sgr-original-dictionary-detailed-word-class = "magenta";
            sgr-original-dictionary-examples = "magenta";
            sgr-original-dictionary-examples-example = [
              "blue"
              "bold"
            ];
            sgr-original-dictionary-examples-original = [
              "green"
              "bold"
              "negative"
            ];
            sgr-original-dictionary-see-also = "magenta";
            sgr-original-dictionary-see-also-phrases = "magenta";
            sgr-original-dictionary-see-also-phrases-item = [
              "white"
              "bold"
              "underline"
            ];
            sgr-original-dictionary-synonyms = "magenta";
            sgr-original-dictionary-synonyms-synonyms = "magenta";
            sgr-original-dictionary-synonyms-synonyms-item = [
              "white"
              "bold"
            ];
            sgr-original-dictionary-synonyms-word-class = "magenta";
            sgr-original-phonetics = [
              "green"
              "bold"
            ];
            sgr-prompt = [
              "blue"
              "bold"
            ];
            sgr-prompt-message = "magenta";
            sgr-prompt-message-original = [
              "blue"
              "bold"
            ];
            sgr-source-seperator = "magenta";
            sgr-target-seperator = "magenta";
            sgr-translation = [
              "white"
              "bold"
            ];
            sgr-translation-phonetics = [
              "white"
              "bold"
            ];
            sgr-welcome-message = [
              "blue"
              "bold"
            ];
            sgr-welcome-submessage = "magenta";
            theme = "init.trans";
            # keep-sorted end
          };
        };
      };
  };
}
