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
      userName = cfg.username;
      userEmail = cfg.email;

      extraConfig = {
        pull.rebase = false;
        init.defaultBranch = "master";
      };
    };
  };
}
