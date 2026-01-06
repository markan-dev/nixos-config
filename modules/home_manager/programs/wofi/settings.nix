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
      hide_scroll = true;
      insensitive = true;
      key_down = "Ctrl-n";
      key_up = "Ctrl-p";
      matching = "multi-contains";
      mode = "drun";
      no_actions = true;
      no_custom_entry = true;
      normal_window = true;
      prompt = "Run";
      width = 500;
    };

    wayland.windowManager.hyprland.settings.windowrule = with config.colorScheme.palette; [
      "match:class wofi, border_color rgb(${base04}), rounding 4, stay_focused on"
    ];
  };
}
