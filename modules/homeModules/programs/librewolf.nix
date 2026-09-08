{
  flake.homeModules.librewolf = {
    config,
    lib,
    ...
  }: {
    options.prefs.librewolf = {
      devTools = lib.mkOption {};
    };

    config = let
      cfg = config.prefs.librewolf;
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
      programs.librewolf = {
        enable = true;
        configPath = "${config.xdg.configHome}/librewolf/librewolf";

        policies = {
          ExtensionSettings = mkExtensions {
            "CanvasBlocker@kkapsner.de" = "canvasblocker";
            "keepassxc-browser@keepassxc.org" = "keepassxc-browser";
            "uBlock0@raymondhill.net" = "ublock-origin";
          };

          SearchEngines = {
            Default = "DuckDuckGo";
            PreventInstalls = true;
            Add = mkSearchEngines {
              "DuckDuckGo" = {
                alias = "@ddg";
                icon = "https://duckduckgo.com/favicon.ico";
                params.q = "{searchTerms}";
                template = "https://noai.duckduckgo.com/search";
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
              "DuckDuckGo No-AI"
              "Mojeek"
              "Startpage"
              "Wikipedia (en)"
            ];
          };
        };
        profiles = {
          profile0 = {
            isDefault = true;

            userChrome = ''
              * {
                font-family: JetBrainsMono Nerd Font;
              }

              .browser-toolbar > * #alltabs-button {
                display: none;
              }
            '';

            settings = {
              "app.normandy.api_url" = "";
              "app.normandy.enabled" = false;
              "app.shield.optoutstudies.enabled" = false;
              "breakpad.reportURL" = "";
              "browser.aboutConfig.showWarning" = false;
              "browser.cache.disk.enable" = false;
              "browser.contentanalysis.default_result" = 0;
              "browser.contentanalysis.enabled" = false;
              "browser.contentblocking.category" = "strict";
              "browser.crashReports.unsubmittedCheck.autoSubmit2" = false;
              "browser.discovery.enabled" = false;
              "browser.download.alwaysOpenPanel" = false;
              "browser.download.always_ask_before_handling_new_types" = true;
              "browser.download.manager.addToRecentDocs" = false;
              "browser.download.start_downloads_in_tmp_dir" = true;
              "browser.download.useDownloadDir" = false;
              "browser.formfill.enable" = false;
              "browser.helperApps.deleteTempFileOnExit" = true;
              "browser.link.open_newwindow" = 3;
              "browser.link.open_newwindow.restriction" = 0;
              "browser.newtabpage.activity-stream.asrouter.userprefs.cfr.addons" = false;
              "browser.newtabpage.activity-stream.asrouter.userprefs.cfr.features" = false;
              "browser.newtabpage.activity-stream.default.sites" = "";
              "browser.newtabpage.activity-stream.feeds.telemetry" = false;
              "browser.newtabpage.activity-stream.showSponsored" = false;
              "browser.newtabpage.activity-stream.showSponsoredCheckboxes" = false;
              "browser.newtabpage.activity-stream.showSponsoredTopSites" = false;
              "browser.newtabpage.activity-stream.telemetry" = false;
              "browser.newtabpage.enabled" = false;
              "browser.places.speculativeConnect.enabled" = false;
              "browser.privatebrowsing.forceMediaMemoryCache" = true;
              "browser.safebrowsing.downloads.remote.enabled" = false;
              "browser.search.separatePrivateDefault" = true;
              "browser.search.separatePrivateDefault.ui.enabled" = true;
              "browser.search.suggest.enabled" = false;
              "browser.sessionstore.privacy_level" = 2;
              "browser.sessionstore.resume_from_crash" = false;
              "browser.shell.shortcutFavicons" = false;
              "browser.startup.homepage" = "chrome://browser/content/blanktab.html";
              "browser.startup.homepage_override.mstone" = "ignore";
              "browser.startup.page" = 0;
              "browser.tabs.closeWindowWithLastTab" = false;
              "browser.tabs.crashReporting.sendReport" = false;
              "browser.tabs.searchclipboardfor.middleclick" = false;
              "browser.toolbars.bookmarks.visibility" = "never";
              "browser.translations.automaticallyPopup" = false;
              "browser.uitour.enabled" = false;
              "browser.urlbar.addons.featureGate" = false;
              "browser.urlbar.amp.featureGate" = false;
              "browser.urlbar.importantDates.featureGate" = false;
              "browser.urlbar.market.featureGate" = false;
              "browser.urlbar.mdn.featureGate" = false;
              "browser.urlbar.quicksuggest.enabled" = false;
              "browser.urlbar.showSearchTerms.enabled" = false;
              "browser.urlbar.speculativeConnect.enabled" = false;
              "browser.urlbar.suggest.quicksuggest.nonsponsored" = false;
              "browser.urlbar.suggest.quicksuggest.sponsored" = false;
              "browser.urlbar.suggest.searches" = false;
              "browser.urlbar.suggest.topsites" = false;
              "browser.urlbar.trending.featureGate" = false;
              "browser.urlbar.weather.featureGate" = false;
              "browser.urlbar.wikipedia.featureGate" = false;
              "browser.urlbar.yelp.featureGate" = false;
              "browser.urlbar.yelpRealtime.featureGate" = false;
              "browser.warnOnQuitShortcut" = false;
              "browser.xul.error_pages.expert_bad_cert" = true;
              "captivedetect.canonicalURL" = "";
              "datareporting.healthreport.uploadEnabled" = false;
              "datareporting.policy.dataSubmissionEnabled" = false;
              "devtools.chrome.enabled" = cfg.devTools;
              "devtools.debugger.remote-enabled" = cfg.devTools;
              "devtools.toolbox.host" = "right";
              "devtools.toolbox.sidebar.width" = 400;
              "dom.disable_window_move_resize" = true;
              "dom.security.https_only_mode" = true;
              "dom.security.https_only_mode_send_http_background_request" = false;
              "extensions.blocklist.enabled" = true;
              "extensions.enabledScopes" = 5;
              "extensions.getAddons.showPane" = false;
              "extensions.htmlaboutaddons.recommendations.enabled" = false;
              "extensions.postDownloadThirdPartyPrompt" = false;
              "extensions.quarantinedDomains.enabled" = true;
              "extensions.webcompat-reporter.enabled" = false;
              "extensions.webcompat.enable_shims" = true;
              "general.autoScroll" = true;
              "geo.provider.ms-windows-location" = false;
              "geo.provider.use_corelocation" = false;
              "geo.provider.use_geoclue" = false;
              "identity.fxaccounts.enabled" = false;
              "media.memory_cache_max_size" = 65536;
              "media.peerconnection.ice.default_address_only" = true;
              "media.peerconnection.ice.proxy_only_if_behind_proxy" = true;
              "media.videocontrols.picture-in-picture.video-toggle.enabled" = false;
              "middlemouse.paste" = false;
              "network.IDN_show_punycode" = true;
              "network.auth.subresource-http-auth-allow" = 1;
              "network.captive-portal-service.enabled" = false;
              "network.connectivity-service.enabled" = false;
              "network.dns.disablePrefetch" = true;
              "network.dns.disablePrefetchFromHTTPS" = true;
              "network.file.disable_unc_paths" = true;
              "network.gio.supported-protocols" = "";
              "network.http.referer.XOriginTrimmingPolicy" = 2;
              "network.http.referer.spoofSource" = false;
              "network.http.speculative-parallel-limit" = 0;
              "network.prefetch-next" = false;
              "network.proxy.socks_remote_dns" = true;
              "pdfjs.disabled" = false;
              "pdfjs.enableScripting" = false;
              "permissions.manager.defaultsUrl" = "";
              "places.history.enabled" = false;
              "privacy.antitracking.isolateContentScriptResources" = true;
              "privacy.clearHistory.browsingHistoryAndDownloads" = false;
              "privacy.clearHistory.cache" = true;
              "privacy.clearHistory.cookiesAndStorage" = false;
              "privacy.clearHistory.formdata" = true;
              "privacy.clearHistory.historyFormDataAndDownloads" = false;
              "privacy.clearOnShutdown_v2.browsingHistoryAndDownloads" = false;
              "privacy.clearOnShutdown_v2.cache" = true;
              "privacy.clearOnShutdown_v2.cookiesAndStorage" = true;
              "privacy.clearOnShutdown_v2.downloads" = false;
              "privacy.clearOnShutdown_v2.formdata" = true;
              "privacy.clearOnShutdown_v2.historyFormDataAndDownloads" = false;
              "privacy.clearSiteData.browsingHistoryAndDownloads" = false;
              "privacy.clearSiteData.cache" = true;
              "privacy.clearSiteData.cookiesAndStorage" = false;
              "privacy.clearSiteData.formdata" = true;
              "privacy.clearSiteData.historyFormDataAndDownloads" = false;
              "privacy.fingerprintingProtection" = true;
              "privacy.fingerprintingProtection.overrides" = "+AllTargets,-CSSPrefersColorScheme";
              "privacy.firstparty.isolate" = false;
              "privacy.resistFingerprinting" = false;
              "privacy.resistFingerprinting.block_mozAddonManager" = true;
              "privacy.sanitize.sanitizeOnShutdown" = true;
              "privacy.sanitize.timeSpan" = 0;
              "privacy.spoof_english" = 1;
              "privacy.trackingprotection.allow_list.baseline.enabled" = true;
              "privacy.trackingprotection.allow_list.convenience.enabled" = true;
              "privacy.userContext.enabled" = true;
              "privacy.userContext.ui.enabled" = true;
              "privacy.window.maxInnerHeight" = 900;
              "privacy.window.maxInnerWidth" = 1600;
              "security.OCSP.require" = false;
              "security.cert_pinning.enforcement_level" = 2;
              "security.csp.reporting.enabled" = false;
              "security.dialog_enable_delay" = 1000;
              "security.pki.crlite_mode" = 2;
              "security.remote_settings.crlite_filters.enabled" = true;
              "security.ssl.require_safe_negotiation" = true;
              "security.ssl.treat_unsafe_negotiation_as_broken" = true;
              "security.tls.enable_0rtt_data" = false;
              "security.tls.version.enable-deprecated" = false;
              "security.webauthn.always_allow_direct_attestation" = false;
              "signon.autofillForms" = false;
              "signon.formlessCapture.enabled" = false;
              "toolkit.coverage.endpoint.base" = "";
              "toolkit.coverage.opt-out" = true;
              "toolkit.legacyUserProfileCustomizations.stylesheets" = true;
              "toolkit.telemetry.archive.enabled" = false;
              "toolkit.telemetry.bhrPing.enabled" = false;
              "toolkit.telemetry.coverage.opt-out" = true;
              "toolkit.telemetry.enabled" = false;
              "toolkit.telemetry.firstShutdownPing.enabled" = false;
              "toolkit.telemetry.newProfilePing.enabled" = false;
              "toolkit.telemetry.server" = "data:,";
              "toolkit.telemetry.shutdownPingSender.enabled" = false;
              "toolkit.telemetry.unified" = false;
              "toolkit.telemetry.updatePing.enabled" = false;
              "toolkit.winRegisterApplicationRestart" = false;
              "widget.non-native-theme.use-theme-accent" = false;
            };
          };
        };
      };
    };
  };
}
