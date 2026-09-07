{self, ...}: {
  flake.homeModules.lazygit = {
    lib,
    pkgs,
    ...
  }: {
    config = let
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
            diffRenderers = [
              {command = "${lib.getExe pkgs.delta} --paging=never";}
            ];
          };

          os = let
            editor = lib.getExe pkgs'.helix;
          in {
            edit = "${editor} -- {{filename}}";
            editAtLine = "${editor} -- {{filename}}:{{line}}";
            editAtLineAndWait = "${editor} -- {{filename}}:{{line}}";
            openDirInEditor = "${editor} -- {{dir}}";
            editInTerminal = true;
          };
        };
      };
    };
  };
}
