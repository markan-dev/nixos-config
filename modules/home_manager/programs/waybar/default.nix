{
  lib,
  config,
  ...
}: let
  cfg = config.custom.programs.waybar;
in {
  options.custom.programs.waybar = {
    enable = lib.mkEnableOption "waybar";
  };

  imports = [
    ./settings.nix
    ./style.nix
  ];

  config = lib.mkIf cfg.enable {
    programs.waybar.enable = true;
    wayland.windowManager.hyprland.settings.exec-once = [
      "waybar"
    ];
  };
}
