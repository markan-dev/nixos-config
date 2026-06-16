{
  flake.homeModules.lazygit = {
    config,
    lib,
    pkgs,
    ...
  }: {
    options.prefs = {
      lazygit.terminalEditor = lib.mkOption {};
    };

    config = let
      terminalEditor = config.prefs.lazygit.terminalEditor;
    in {
      programs.lazygit = {
        enable = true;

        settings = {
          disableStartupPopups = true;
          notARepository = "quit";
          promptToReturnFromSubprocess = false;

          gui = {
            useHunkModeInStagingView = false;
            skipAmendWarning = true;
            skipDiscardChangeWarning = true;
            skipStashWarning = true;
            skipNoStagedFilesWarning = true;
            skipRewordInEditorWarning = true;
            skipSwitchWorktreeOnCheckoutWarning = true;
            showRandomTip = false;
            showCommandLog = false;
          };

          git = {
            autoFetch = false;
            pagers = [
              {pager = "${lib.getExe pkgs.delta} --paging=never";}
            ];
          };

          os = {
            edit = "${terminalEditor} -- {{filename}}";
            editAtLine = "${terminalEditor} -- {{filename}}:{{line}}";
            editAtLineAndWait = "${terminalEditor} -- {{filename}}:{{line}}";
            openDirInEditor = "${terminalEditor} -- {{dir}}";
            editInTerminal = true;
          };
        };
      };
    };
  };
}
