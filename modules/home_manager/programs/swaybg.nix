{
  lib,
  config,
  pkgs,
  ...
}: let
  cfg = config.custom.programs.swaybg;
  global = config.custom.global;
in {
  options.custom.programs.swaybg = {
    enable = lib.mkEnableOption "swaybg";
  };

  config = lib.mkIf cfg.enable {
    home.packages = with pkgs; [swaybg];
    wayland.windowManager.hyprland.settings.exec-once = [
      "swaybg -i ${global.wallpaperPath} --mode fill"
    ];
  };
}
