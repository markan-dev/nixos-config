{
  lib,
  config,
  ...
}:
let
  cfg = config.custom.services.dunst;
  global = config.custom.global;
in
{
  options.custom.services.dunst = {
    enable = lib.mkEnableOption "dunst";
  };
  config = lib.mkIf cfg.enable {
    services.dunst =
      with builtins;
      let
        width = 400;
        mkColorRule = category: color: {
          name = "rule_${category}";
          value = {
            inherit category;
            foreground = "#${color}";
            highlight = "#${color}";
          };
        };
        mkColorRules = rules: rules |> lib.mapAttrsToList mkColorRule |> listToAttrs;
      in
      {
        enable = true;

        settings =
          with config.colorScheme.palette;
          {
            global = {
              inherit width;
              background = "#${base01}";
              corner_radius = global.border.radius;
              follow = "mouse";
              font = "${global.fontFamily} 13";
              format = "<b>%s</b>\n<i>%b</i>";
              frame_color = "#${base04}";
              frame_width = global.border.size;
              gap_size = global.gap;
              history_length = 0;
              horizontal_padding = 2 * global.gap;
              icon_corner_radius = global.border.radius;
              offset = "(${toString global.gap}, 0)";
              padding = 2 * global.gap;
              progress_bar_corner_radius = 2;
              progress_bar_frame_width = 0;
              progress_bar_height = 4;
              progress_bar_max_width = width - 4 * global.gap;
              show_indicators = false;
              stack_duplicates = false;
            };

            urgency_low = {
              timeout = 1;
            };

            urgency_normal = {
              timeout = 4;
              override_pause_level = 30;
            };

            urgency_critical = {
              timeout = 8;
              override_pause_level = 60;
              frame_color = "#${base08}";
              foreground = "#${base08}";
              highlight = "#${base08}";
            };
          }
          // mkColorRules {
            "*" = base0D;
            audio = base0B;
            brightness = base0A;
            gamemode = base0C;
            kill = base08;
            player = base0E;
            system = base09;
          };
      };
  };
}
