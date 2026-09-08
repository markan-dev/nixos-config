{self, ...}: {
  flake.homeModules.lazygit = {
    config,
    lib,
    pkgs,
    ...
  }: {
    options.prefs.lazygit = {
      terminalEditor = lib.mkOption {};
    };

    config = let
      pkgs' = self.packages.${pkgs.stdenv.hostPlatform.system};
      cfg = config.prefs.lazygit;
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
            diffRenderers = [
              {command = "${lib.getExe pkgs.delta} --paging=never";}
            ];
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
