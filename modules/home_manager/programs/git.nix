{
  lib,
  config,
  ...
}: let
  cfg = config.custom.programs.git;
in {
  options.custom.programs.git = {
    enable = lib.mkEnableOption "git";
    username = lib.mkOption {default = "";};
    email = lib.mkOption {default = "";};
  };

  config = lib.mkIf cfg.enable {
    programs.git = {
      enable = true;

      settings = {
        pull.rebase = false;
        init.defaultBranch = "master";

        user = {
          name = cfg.username;
          email = cfg.email;
        };
      };
    };
  };
}
