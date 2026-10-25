{
  flake.homeModules.nushell = {
    config,
    lib,
    ...
  }: {
    options.prefs.nushell = {
      terminalEditor = lib.mkOption {};
    };

    config = let
      cfg = config.prefs.nushell;
    in {
      programs.nushell = {
        enable = true;
        loadSessionVariables = true;
        settings = {
          show_banner = false;
          buffer_editor = cfg.terminalEditor;
        };
        configFile.text = ''
          $env.PROMPT_COMMAND_RIGHT = ""
        '';
      };
    };
  };
}
