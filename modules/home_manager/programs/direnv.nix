{
  lib,
  config,
  ...
}: let
  cfg = config.custom.programs.direnv;
in {
  options.custom.programs.direnv = {
    enable = lib.mkEnableOption "direnv";
    whitelist = lib.mkOption {default = [];};
  };

  config = with builtins;
    lib.mkIf cfg.enable {
      programs.direnv = {
        enable = true;
        silent = true;
        nix-direnv.enable = true;
        config.whitelist.prefix = map (dir:
          if substring 0 1 dir == "/"
          then dir
          else "${config.home.homeDirectory}/${dir}")
        cfg.whitelist;
      };
    };
}
