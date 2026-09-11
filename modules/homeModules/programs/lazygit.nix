{
  flake.homeModules.lazygit = {
    config,
    lib,
    ...
  }: {
    options.prefs.lazygit = {
      terminalEditor = lib.mkOption {};
    };

    config = let
      cfg = config.prefs.lazygit;
    in {
      programs.lazygit = {
        enable = true;

        settings = {
          disableStartupPopups = true;
          git.autoFetch = false;
          notARepository = "quit";
          promptToReturnFromSubprocess = false;

          gui = {
            skipAmendWarning = true;
            skipDiscardChangeWarning = true;
            skipStashWarning = true;
            skipNoStagedFilesWarning = true;
            skipRewordInEditorWarning = true;
            skipSwitchWorktreeOnCheckoutWarning = true;
            showRandomTip = false;
            showCommandLog = false;
            spinner = {
              frames = ["⣾" "⣷" "⣯" "⣟" "⡿" "⢿" "⣻" "⣽"];
              rate = 80;
            };
          };

          os = {
            edit = "${cfg.terminalEditor} -- {{filename}}";
            editAtLine = "${cfg.terminalEditor} -- {{filename}}:{{line}}";
            editAtLineAndWait = "${cfg.terminalEditor} -- {{filename}}:{{line}}";
            openDirInEditor = "${cfg.terminalEditor} -- {{dir}}";
            editInTerminal = true;
          };
        };
      };
    };
  };
}
