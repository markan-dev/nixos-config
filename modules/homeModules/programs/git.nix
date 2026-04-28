{
  flake.homeModules.git = {
    config,
    lib,
    ...
  }: {
    options.prefs = {
      git = {
        username = lib.mkOption {};
        email = lib.mkOption {};
      };
    };

    config = {
      programs.git = {
        enable = true;

        settings = {
          core.editor = "$EDITOR";
          pull.rebase = false;
          init.defaultBranch = "master";
          user = config.prefs.git;
        };
      };
    };
  };
}
