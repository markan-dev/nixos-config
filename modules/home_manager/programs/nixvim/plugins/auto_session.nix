{config, ...}: let
  cfg = config.custom.programs.nixvim;
in {
  programs.nixvim.plugins.auto-session = {
    enable = true;
    settings = {
      allowed_dirs = cfg.sessionDirs;
    };
  };
}
