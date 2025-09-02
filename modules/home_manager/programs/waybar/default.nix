{ lib, config, ... }:
let
  cfg = config.custom.programs.waybar;
  hyprland_cfg = config.wayland.windowManager.hyprland;
in
{
  options.custom.programs.waybar = {
    enable = lib.mkEnableOption "waybar";
    battery = {
      name = lib.mkOption { };
      criticalTreshold = lib.mkOption { };
    };
  };

  imports = [
    ./settings.nix
    ./style.nix
  ];

  config = lib.mkIf cfg.enable {
    programs.waybar.enable = true;
    wayland.windowManager.hyprland.settings.exec-once = lib.mkIf hyprland_cfg.enable [
      "waybar"
    ];
  };
}
