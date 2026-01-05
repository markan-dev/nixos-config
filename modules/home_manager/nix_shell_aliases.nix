{
  lib,
  config,
  ...
}: let
  cfg = config.custom.shellAliases;
  global = config.custom.global;
in {
  options.custom.shellAliases = {
    enable = lib.mkEnableOption "shellAliases";
  };

  config = lib.mkIf cfg.enable {
    home.shellAliases = with global.cmd; {
      inherit rebuild upgrade;
      collect_garbage = collectGarbage;
      create_zip = createZip;
      init_dev_shell = initDevShell;
    };
  };
}
