{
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
    packages.librewolf = pkgs.wrapFirefox pkgs.librewolf-unwrapped {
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
          Default = "DuckDuckGo (No AI)";
          PreventInstalls = true;
          Add = mkSearchEngines {
            "DuckDuckGo (No AI)" = {
              template = "https://noai.duckduckgo.com/search";
              params.q = "{searchTerms}";
              icon = "https://duckduckgo.com/favicon.ico";
              alias = "@ddg";
            };
            "Lumo AI" = {
              template = "https://lumo.proton.me/guest";
              params.q = "{searchTerms}";
              icon = "https://lumo.proton.me/assets/static/favicon.c3c7c9e00e0d5ffdc91f.svg";
              alias = "@lm";
            };
            "NixOS Options" = {
              template = "https://search.nixos.org/options";
              params = {
                channel = "unstable";
                query = "{searchTerms}";
              };
              icon = "https://search.nixos.org/images/nixos-logomark-default-gradient-none.svg";
              alias = "@no";
            };
            "NixOS Packages" = {
              template = "https://search.nixos.org/packages";
              params = {
                channel = "unstable";
                query = "{searchTerms}";
              };
              icon = "https://search.nixos.org/images/nixos-logomark-default-gradient-none.svg";
              alias = "@np";
            };
            "NixOS Wiki" = {
              template = "https://wiki.nixos.org/w/index.php";
              params.search = "{searchTerms}";
              icon = "https://wiki.nixos.org/favicon.ico";
              alias = "@nw";
            };
            "Noogle" = {
              template = "https://noogle.dev/q";
              params.term = "{searchTerms}";
              icon = "https://noogle.dev/favicon.png";
              alias = "@ng";
            };
            "Diki" = {
              template = "https://www.diki.pl/slownik-angielskiego";
              params.q = "{searchTerms}";
              icon = "https://www.diki.pl/images/favicon/diki/favicon-16x16.png";
              alias = "@dk";
            };
            "Nerd Fonts" = {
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
      };
    };
  };
}
