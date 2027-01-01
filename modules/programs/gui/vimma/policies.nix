{
  ...
}:

{
  zen.programs.gui.vimma-browser.policies = {
    homeManagerNixos =
      {
        ...
      }:
      {
        programs.vimma-browser = {
          policies = {
            # keep-sorted start block=yes
            AutofillAddressEnabled = false;
            AutofillCreditCardEnabled = false;
            CaptivePortal = false;
            DisableBuiltinPDFViewer = true; # если используешь внешний PDF-вьюер (zathura и т.д.)
            DisableFirefoxScreenshots = true;
            DisableFirefoxStudies = true;
            DisableFormHistory = true;
            DisablePocket = true;
            DisableTelemetry = true;
            DontCheckDefaultBrowser = true;
            EnableTrackingProtection = {
              Value = true;
              Locked = true;
              Cryptomining = true;
              Fingerprinting = false;
              EmailTracking = true;
            };
            ExtensionSettings = {
              "*" = {
                default_area = "menupanel";
                installation_mode = "allowed";
              };
            };
            FirefoxHome = {
              Pocket = false;
              Snippets = false;
            };
            GenerativeAI = {
              Enabled = false;
              Chatbot = false;
              LinkPreviews = false;
              TabGroups = false;
              Locked = false;
            };
            HardwareAcceleration = true;
            NetworkPrediction = false;
            PDFjs.Enabled = false;
            SanitizeOnShutdown = {
              Cache = true;
              Cookies = false;
              Downloads = true;
              FormData = true;
              History = false;
              OfflineApps = true;
              Sessions = false;
            };
            SearchEngines = {
              Remove = [
                "Google"
                "Bing"
                "DuckDuckGo"
                "Perplexity"
                "Wikipedia (en)"
              ];
            };
            # keep-sorted end
          };
        };
      };
  };
}
