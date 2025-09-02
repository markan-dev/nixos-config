{
  lib,
  config,
  ...
}:
let
  cfg = config.custom.programs.kitty;
  global = config.custom.global;
in
{
  options.custom.programs.kitty = {
    enable = lib.mkEnableOption "kitty";
  };

  config = lib.mkIf cfg.enable {
    programs.kitty = {
      enable = true;
      shellIntegration.mode = "no-cursor";

      font = {
        name = global.fontFamily;
        size = 13;
      };

      settings = with config.colorScheme.palette; {
        confirm_os_window_close = 0;
        enable_audio_bell = false;
        cursor_shape = "block";
        cursor = "#${base0D}";
        background = "#${base00}";
        foreground = "#${base07}";
        background_opacity = 0.8;
        window_padding_width = "${toString (0.5 * global.gap)} ${toString global.gap}";
        placement_strategy = "top";
        color0 = "#${base00}";
        color1 = "#${base08}";
        color2 = "#${base0B}";
        color3 = "#${base0A}";
        color4 = "#${base0D}";
        color5 = "#${base0E}";
        color6 = "#${base0C}";
        color7 = "#${base07}";
        color8 = "#${base04}";
        color9 = "#${base0F}";
        color10 = "#${base0B}";
        color11 = "#${base09}";
        color12 = "#${base0D}";
        color13 = "#${base0E}";
        color14 = "#${base0C}";
        color15 = "#${base05}";
      };
    };
  };
}
