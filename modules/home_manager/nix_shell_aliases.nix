{
  lib,
  config,
  ...
}: let
  cfg = config.custom.nixShellAliases;
  cmd = config.custom.global.cmd;
in {
  options.custom.nixShellAliases = {
    enable = lib.mkEnableOption "nixShellAliases";
  };

  config = lib.mkIf cfg.enable {
    home.shellAliases = with cmd; {
      inherit rebuild upgrade;
      collect_garbage = collectGarbage;
    };
  };
}
