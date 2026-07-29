{inputs, ...}: {
  perSystem = {
    lib,
    pkgs,
    ...
  }: let
    mkTemplateParams = params:
      params
      |> lib.mapAttrsToList (name: value: lib.concatStrings [name "=" value])
      |> lib.concatStringsSep "&";

    mkSearchEngines = lib.mapAttrsToList (
      name: {
        icon,
        template,
        params,
        alias,
      }: {
        Name = name;
        URLTemplate =
          lib.concatStrings [template "?" (mkTemplateParams params)];
        IconURL = icon;
        Alias = alias;
      }
    );

    mkExtensions = extensions:
      extensions
      |> builtins.mapAttrs (
        _: urlId: {
          install_url = "https://addons.mozilla.org/en-US/firefox/downloads/latest/${urlId}/latest.xpi";
          installation_mode = "force_installed";
          private_browsing = true;
          default_area = "navbar";
        }
      );
  in {
    packages.zen-browser = pkgs.wrapFirefox inputs.zen-browser.packages.${pkgs.stdenv.hostPlatform.system}.zen-browser-unwrapped {
      extraPolicies = {
        AutofillAddressEnabled = true;
        AutofillCreditCardEnabled = false;
        Cookies.Behavior = "reject-tracker-and-partition-foreign";
        DisableAppUpdate = true;
        DisableFeedbackCommands = true;
        DisableFirefoxStudies = true;
        DisablePocket = true;
        DisableTelemetry = true;
        DontCheckDefaultBrowser = true;
        HardwareAcceleration = true;
        HttpsOnlyMode = "force_enabled";
        NoDefaultBookmarks = true;
        OfferToSaveLogins = false;
        SanitizeOnShutdown = true;
        SearchSuggestEnabled = true;

        EnableTrackingProtection = {
          Cryptomining = true;
          EmailTracking = true;
          Fingerprinting = true;
          SuspectedFingerprinting = true;
          Value = true;
        };

        ExtensionSettings = mkExtensions {
          "CanvasBlocker@kkapsner.de" = "canvasblocker";
          "keepassxc-browser@keepassxc.org" = "keepassxc-browser";
          "uBlock0@raymondhill.net" = "ublock-origin";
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

        SearchEngines = {
          Default = "Startpage";
          PreventInstalls = true;
          Add = mkSearchEngines {
            Startpage = {
              template = "https://startpage.com/search";
              params.q = "{searchTerms}";
              icon = "https://www.startpage.com/favicon.ico";
              alias = "@sp";
            };
            MyNixOS = {
              template = "https://mynixos.com/search";
              params.q = "{searchTerms}";
              icon = "https://mynixos.com/favicon.ico";
              alias = "@mn";
            };
            Noogle = {
              template = "https://noogle.dev/q";
              params.term = "{searchTerms}";
              icon = "https://noogle.dev/favicon.png";
              alias = "@ng";
            };
            Diki = {
              template = "https://www.diki.pl/slownik-angielskiego";
              params.q = "{searchTerms}";
              icon = "https://www.diki.pl/images/favicon/diki/favicon-16x16.png";
              alias = "@dk";
            };
            NerdFonts = {
              template = "https://www.nerdfonts.com/cheat-sheet";
              params.q = "{searchTerms}";
              icon = "https://www.nerdfonts.com/assets/img/favicon.ico";
              alias = "@nf";
            };
          };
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

        Preferences = {
          "browser.aboutConfig.showWarning" = false;
          "browser.cache.offline.enable" = false;
          "browser.display.document_color_use" = 0;
          "browser.gesture.swipe.left" = "";
          "browser.gesture.swipe.right" = "";
          "browser.newtabpage.activity-stream.default.sites" = "";
          "browser.search.region" = "US";
          "browser.search.separatePrivateDefault" = false;
          "browser.search.suggest.enabled.private" = true;
          "browser.startup.page" = 1;
          "browser.tabs.warnOnClose" = false;
          "browser.translations.automaticallyPopup" = false;
          "browser.urlbar.speculativeConnect.enable" = false;
          "browser.warnOnQuitShortcut" = false;
          "dom.battery.enabled" = false;
          "dom.event.clipboardevents.enabled" = false;
          "general.autoScroll" = true;
          "media.navigator.enabled" = false;
          "media.videocontrols.picture-in-picture.enabled" = false;
          "media.webspeech.synth.dont_notify_on_error" = true;
          "network.cookie.cookieBehavior" = 1;
          "network.trr.mode" = 3;
          "places.history.enabled" = false;
          "toolkit.legacyUserProfileCustomizations.stylesheets" = true;
        };
      };
    };
  };
}
