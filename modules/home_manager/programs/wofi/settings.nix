{ lib, config, ... }:
let
  cfg = config.custom.programs.wofi;
  hyprland_cfg = config.wayland.windowManager.hyprland;
in
{
  config = lib.mkIf cfg.enable {
    programs.wofi.settings = {
      height = 350;
      width = 500;
      exec_search = true;
      hide_scroll = true;
      normal_window = true;
      insensitive = true;
      matching = "fuzzy";
      mode = "drun";
      no_actions = true;
      prompt = "Run";
    };

    wayland.windowManager.hyprland.settings.windowrule =
      with config.colorScheme.palette;
      lib.mkIf hyprland_cfg.enable [
        "bordercolor rgb(${base04}), class:^(wofi)$"
        "stayfocused, class:^(wofi)$"
        "animation gnomed, class:^(wofi)$"
      ];
  };

}
