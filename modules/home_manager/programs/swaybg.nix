{
  lib,
  config,
  pkgs,
  ...
}:
let
  cfg = config.custom.programs.swaybg;
  wallpaperPath = config.custom.global.wallpaperPath;
  hyprland_enabled = config.wayland.windowManager.hyprland.enable;
in
{
  options.custom.programs.swaybg = {
    enable = lib.mkEnableOption "swaybg";
  };

  config = lib.mkIf cfg.enable {
    home.packages = with pkgs; [ swaybg ];
    wayland.windowManager.hyprland.settings.exec-once = lib.mkIf hyprland_enabled [
      "swaybg -i ${wallpaperPath} --mode fill"
    ];
  };
}
