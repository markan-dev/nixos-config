{inputs, ...}: {
  flake.homeModules.zen-browser = {
    config,
    lib,
    pkgs,
    ...
  }: {
    options.prefs = {
      zen-browser = {
        clearCookies = lib.mkOption {default = true;};
        defaultSearchEngine = lib.mkOption {};
        extensions = lib.mkOption {default = [];};
        searchEngines = lib.mkOption {default = [];};
        dns = {
          enable = lib.mkOption {default = true;};
          provider = lib.mkOption {
            default = "https://firefox.dns.nextdns.io/";
          };
        };
      };
    };

    config = let
      cfg = config.prefs.zen-browser;
      mkTemplateParams = params:
        params
        |> lib.mapAttrsToList (n: v: "${n}=${v}")
        |> lib.concatStringsSep "&";

      mkSearchEngines = engines:
        lib.mapAttrsToList (
          name: {
            icon,
            template,
            params,
            alias,
          }: {
            Name = name;
            URLTemplate = "${template}?${mkTemplateParams params}";
            IconURL = icon;
            Alias = alias;
          }
        )
        engines;

      mkExtensions = extensions:
        builtins.mapAttrs (
          _: {
            urlId,
            pin ? false,
            privateMode ? false,
          }: {
            install_url = "https://addons.mozilla.org/en-US/firefox/downloads/latest/${urlId}/latest.xpi";
            installation_mode = "force_installed";
            private_browsing = privateMode;
            default_area =
              if pin
              then "navbar"
              else "menupanel";
          }
        )
        extensions;
    in {
      home.packages = [
        (pkgs.wrapFirefox inputs.zen-browser.packages.${pkgs.stdenv.hostPlatform.system}.zen-browser-unwrapped {
          extraPolicies =
            {
              AutofillAddressEnabled = true;
              AutofillCreditCardEnabled = false;
              Cookies.Behavior = "reject-tracker-and-partition-foreign";
              DisableAppUpdate = true;
              DisableFeedbackCommands = true;
              DisableFirefoxStudies = true;
              DisablePocket = true;
              DisableTelemetry = true;
              DontCheckDefaultBrowser = true;
              EnableTrackingProtection = {
                Cryptomining = true;
                EmailTracking = true;
                Fingerprinting = true;
                SuspectedFingerprinting = true;
                Value = true;
              };
              ExtensionSettings =
                mkExtensions cfg.extensions
                // lib.optionalAttrs (!cfg.devMode) {
                  "*".installation_mode = "blocked";
                };
              FirefoxHome = {
                Highlights = false;
                Pocket = false;
                Search = false;
                Snippets = false;
                SponsoredPocket = false;
                SponsoredStories = false;
                SponsoredTopSites = false;
                Stories = false;
                TopSites = false;
              };
              HardwareAcceleration = true;
              HttpsOnlyMode = "force_enabled";
              NoDefaultBookmarks = true;
              OfferToSaveLogins = false;
              SanitizeOnShutdown = cfg.clearCookies;
              SearchEngines = {
                Default = cfg.defaultSearchEngine;
                PreventInstalls = true;
                Add = mkSearchEngines cfg.searchEngines;
                Remove = [
                  "Amazon.com"
                  "Bing"
                  "DuckDuckGo"
                  "Google"
                  "eBay"
                  "Wikipedia (en)"
                  "Perplexity"
                ];
              };
              SearchSuggestEnabled = true;
              Preferences =
                {
                  "browser.aboutConfig.showWarning" = false;
                  "browser.cache.offline.enable" = false;
                  "browser.display.document_color_use" = 0;
                  "browser.gesture.swipe.left" = "";
                  "browser.gesture.swipe.right" = "";
                  "browser.newtabpage.activity-stream.default.sites" = "";
                  "browser.search.region" = "US";
                  "browser.search.separatePrivateDefault" = false;
                  "browser.search.suggest.enabled.private" = true;
                  "browser.tabs.warnOnClose" = false;
                  "browser.translations.automaticallyPopup" = false;
                  "browser.urlbar.speculativeConnect.enable" = false;
                  "cookiebanners.service.mode" = 2;
                  "cookiebanners.service.mode.privateBrowsing" = 2;
                  "dom.battery.enabled" = false;
                  "dom.event.clipboardevents.enabled" = false;
                  "media.navigator.enabled" = false;
                  "media.videocontrols.picture-in-picture.enabled" = false;
                  "media.webspeech.synth.dont_notify_on_error" = true;
                  "network.cookie.cookieBehavior" = 1;
                  "places.history.enabled" = false;
                  "privacy.donottrackheader.enabled" = true;
                  "privacy.firstparty.isolate" = true;
                  "toolkit.legacyUserProfileCustomizations.stylesheets" = true;
                }
                // lib.optionalAttrs cfg.dns.enable {
                  "network.trr.mode" = 3;
                };
            }
            // lib.optionalAttrs cfg.dns.enable {
              DNSOverHTTPS = {
                Enabled = true;
                ProviderURL = cfg.dns.provider;
              };
            };
        })
      ];
    };
  };
}
