{
  flake.homeModules.git = {
    config,
    lib,
    ...
  }: {
    options.prefs = {
      git.user = {
        name = lib.mkOption {};
        email = lib.mkOption {};
      };
    };

    config = {
      programs.git = {
        enable = true;

        settings = {
          pull.rebase = false;
          init.defaultBranch = "main";
          user = config.prefs.git.user;
        };
      };
    };
  };
}
