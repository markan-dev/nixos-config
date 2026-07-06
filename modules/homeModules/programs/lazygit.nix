{self, ...}: {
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
      pkgs' = self.packages.${pkgs.stdenv.hostPlatform.system};
    in {
      programs.lazygit = {
        enable = true;
        package = pkgs'.lazygit;

        settings = {
          disableStartupPopups = true;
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
