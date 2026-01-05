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
      create_project = createProject;
      create_zip = createZip;
      nixos_collect_garbage = collectGarbage;
      nixos_rebuild = rebuild;
      nixos_reload = reload;
      nixos_upgrade = upgrade;
    };
  };
}
