{
  lib,
  config,
  ...
}: let
  cfg = config.custom.programs.hyprland;
in {
  options.custom.programs.hyprland = {
    enable = lib.mkEnableOption "hyprland";
  };

  config.programs.hyprland = lib.mkIf cfg.enable {
    enable = true;
    withUWSM = true;
    systemd.setPath.enable = true;
    xwayland.enable = true;
  };
}
