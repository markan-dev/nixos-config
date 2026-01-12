{
  lib,
  config,
  ...
}: let
  cfg = config.custom.programs.helix;
in {
  programs.helix = lib.mkIf cfg.enable {
    settings.theme = "onedark";
  };
}
