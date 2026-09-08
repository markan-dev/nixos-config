{
  flake.homeModules.git = {
    programs.git = {
      enable = true;
      settings = {
        pull.rebase = false;
        init.defaultBranch = "main";
        user = {
          name = "markan";
          email = "marek.kandulski@proton.me";
        };
      };
    };
  };
}
