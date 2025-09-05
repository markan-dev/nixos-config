{
  lib,
  config,
  ...
}: let
  cfg = config.custom.shellAliases;
  cmd = config.custom.global.cmd;
in {
  options.custom.shellAliases = {
    enable = lib.mkEnableOption "shellAliases";
  };

  config = lib.mkIf cfg.enable {
    home.shellAliases = with cmd; {
      inherit rebuild upgrade;
      collect_garbage = collectGarbage;
      create_dev_shell = createDevShell;
    };
  };
}
