{
  flake.homeModules.lazygit = {
    lib,
    pkgs,
    ...
  }: {
    programs.lazygit = {
      enable = true;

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
        };

        git = {
          autoFetch = false;
          pagers = [
            {pager = "${lib.getExe pkgs.delta} --paging=never";}
          ];
        };
      };
    };
  };
}
