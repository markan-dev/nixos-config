{
  flake.homeModules.librewolf = {
    config,
    lib,
    ...
  }: {
    options.prefs.librewolf.policies = {
      extensions = lib.mkOption {};
      searchEngines = {
        default = lib.mkOption {};
        engines = lib.mkOption {};
      };
    };

    config = let
      cfg = config.prefs.librewolf.policies;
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
          _: urlId: {
            install_url = "https://addons.mozilla.org/en-US/firefox/downloads/latest/${urlId}/latest.xpi";
            installation_mode = "force_installed";
            private_browsing = true;
            default_area = "navbar";
          }
        );
    in {
      programs.librewolf.policies = {
        ExtensionSettings = mkExtensions cfg.extensions;

        SearchEngines = {
          Default = cfg.searchEngines.default;
          PreventInstalls = true;
          Add = mkSearchEngines cfg.searchEngines.engines;
          Remove = [
            "DuckDuckGo No-AI"
            "Mojeek"
            "Startpage"
            "Wikipedia (en)"
          ];
        };
      };
    };
  };
}
