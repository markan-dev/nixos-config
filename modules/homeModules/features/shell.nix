{
  flake.homeModules.shell = {
    config,
    lib,
    ...
  }: {
    options.prefs.shell = {
      flakeDir = lib.mkOption {};
      terminal = lib.mkOption {};
      terminalEditor = lib.mkOption {};
    };

    config = let
      cfg = config.prefs.shell;
    in {
      programs = {
        nushell = {
          enable = true;
          environmentVariables = {
            EDITOR = cfg.terminalEditor;
            NH_OS_FLAKE = cfg.flakeDir;
            NH_SHOW_ACTIVATION_LOGS = 1;
            TERMINAL = cfg.terminal;
            VISUAL = cfg.terminalEditor;
          };
          settings = {
            show_banner = false;
            buffer_editor = cfg.terminalEditor;
          };
        };

        nix-your-shell = {
          enable = true;
          nix-output-monitor.enable = true;
        };

        starship = {
          enable = true;
          settings = {
            add_newline = false;
          };
        };

        carapace.enable = true;
        fzf.enable = true;
        nh.enable = true;
        zoxide.enable = true;
      };
    };
  };
}
