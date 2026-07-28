{
  flake.homeModules.librewolf = {
    config,
    lib,
    ...
  }: {
    options.prefs = {
      librewolf.fontFamily = lib.mkOption {};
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

        profiles.profile0 = {
          isDefault = true;

          settings = {
            "browser.newtabpage.enabled" = false;
            "browser.startup.homepage" = "about:blank";
            "browser.toolbars.bookmarks.visibility" = "never";
            "browser.translations.automaticallyPopup" = false;
            "browser.warnOnQuitShortcut" = false;
            "devtools.toolbox.host" = "right";
            "devtools.toolbox.sidebar.width" = 400;
            "general.autoScroll" = true;
            "librewolf.webgl.prompt.hide" = false;
            "middlemouse.paste" = false;
            "privacy.resistFingerprinting.letterboxing" = true;
          };

          userChrome = ''
            #urlbar {
              font-family: ${cfg.fontFamily};
            }

          '';
        };
        policies = {
          ExtensionSettings = mkExtensions {
            "CanvasBlocker@kkapsner.de" = "canvasblocker";
            "keepassxc-browser@keepassxc.org" = "keepassxc-browser";
            "uBlock0@raymondhill.net" = "ublock-origin";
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
              "Bing"
              "DuckDuckGo Lite"
              "DuckDuckGo"
              "Google"
              "Meta Ger"
              "Mojeek"
              "Perplexity"
              "Searx Belgium"
              "Wikipedia (en)"
            ];
          };
        };
      };
    };
  };
}
