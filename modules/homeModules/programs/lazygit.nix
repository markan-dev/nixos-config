{
  flake.homeModules.lazygit = {
    programs.lazygit = {
      enable = true;

      settings = {
        git.autoFetch = false;

        os = {
          edit = "$EDITOR -- {{filename}}";
          editAtLine = "$EDITOR -- {{filename}}:{{line}}";
          editAtLineAndWait = "$EDITOR -- {{filename}}:{{line}}";
          openDirInEditor = "$EDITOR -- {{dir}}";
          editInTerminal = true;
        };
      };
    };
  };
}
