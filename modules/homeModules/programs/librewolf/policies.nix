{
  flake.homeModules.librewolf = {lib, ...}: {
    config = let
      mkTemplateParams = params:
        params
        |> lib.mapAttrsToList (name: value: "${name}=${value}")
        |> lib.concatStringsSep "&";

      mkSearchEngines = lib.mapAttrsToList (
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
      );

      mkExtensions = extensions:
        extensions
        |> builtins.mapAttrs (
          _: {
            url,
            pin ? false,
          }:
            {
              install_url = "https://addons.mozilla.org/en-US/firefox/downloads/latest/${url}/latest.xpi";
              installation_mode = "force_installed";
              private_browsing = true;
            }
            // lib.optionalAttrs pin {
              default_area = "navbar";
            }
        );
    in {
      programs.librewolf.policies = {
        ExtensionSettings = mkExtensions {
          "CanvasBlocker@kkapsner.de" = {
            url = "canvasblocker";
            pin = true;
          };
          "FirefoxColor@mozilla.com" = {
            url = "firefox-color";
          };
          "keepassxc-browser@keepassxc.org" = {
            url = "keepassxc-browser";
            pin = true;
          };
          "uBlock0@raymondhill.net" = {
            url = "ublock-origin";
            pin = true;
          };
        };

        SearchEngines = {
          Remove = [
            "DuckDuckGo No-AI"
            "Mojeek"
            "Startpage"
            "Wikipedia (en)"
          ];
          PreventInstalls = true;
          Default = "DuckDuckGo";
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
        };
      };
    };
  };
}
