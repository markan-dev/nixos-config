{
  lib,
  config,
  ...
}: let
  cfg = config.custom.programs.wofi;
in {
  config = lib.mkIf cfg.enable {
    programs.wofi.settings = {
      height = 350;
      width = 500;
      exec_search = true;
      hide_scroll = true;
      normal_window = true;
      insensitive = true;
      matching = "multi-contains";
      mode = "drun";
      no_actions = true;
      prompt = "Run";
      key_down = "Ctrl-j";
      key_left = "Ctrl-h";
      key_right = "Ctrl-l";
      key_up = "Ctrl-k";
    };

    wayland.windowManager.hyprland.settings.windowrule = with config.colorScheme.palette; [
      "bordercolor rgb(${base04}), class:^(wofi)$"
      "rounding 4, class:^(wofi)$"
      "stayfocused, class:^(wofi)$"
    ];
  };
}
