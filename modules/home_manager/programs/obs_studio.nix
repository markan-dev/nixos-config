{
  lib,
  config,
  ...
}: let
  cfg = config.custom.programs.obs-studio;
in {
  options.custom.programs.obs-studio = {
    enable = lib.mkEnableOption "obs-studio";
  };

  config = lib.mkIf cfg.enable {
    programs.obs-studio = {
      enable = true;
      enableVirtualCamera = true;
    };
  };
}
