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
      inherit rebuild reload upgrade;
      create_project = createProject;
      create_zip = createZip;
      collect_garbage = collectGarbage;
    };
  };
}
