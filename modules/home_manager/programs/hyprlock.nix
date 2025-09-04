{
  lib,
  config,
  ...
}: let
  cfg = config.custom.programs.hyprlock;
  global = config.custom.global;
in {
  options.custom.programs.hyprlock = {
    enable = lib.mkEnableOption "hyprlock";
  };

  config = lib.mkIf cfg.enable {
    programs.hyprlock = {
      enable = true;
      settings = with config.colorScheme.palette; {
        general = {
          hide_cursor = true;
          ignore_empty_input = true;
          fail_timeout = 2000;
        };

        background = {
          path = global.wallpaperPath;
          blur_passes = 3;
          blur_size = 5;
        };

        label = {
          text = ''
            cmd[update:1000]\
            diff=$((3 - $ATTEMPTS));\
            if (( $diff > 0 )); then\
                color='${base0D}';\
                message=$diff;\
            else\
                color='${base08}';\
                message='locked';\
            fi;\
            echo "${config.home.username} (<span foreground='##$color'>$message</span>) $TIME"
          '';
          font_family = global.fontFamily;
          font_size = 24;
          color = "rgb(${base07})";
          position = "0, 60";
          halign = "center";
          valign = "center";
        };

        input-field = {
          font_family = global.fontFamily;
          size = "300, 45";
          outline_thickness = 2;
          inner_color = "rgb(${base00})";
          placeholder_text = "<b>Input Password...</b>";
          fail_text = "<b>$FAIL</b>";
          outer_color = "rgb(${base0D})";
          check_color = "rgb(${base0A})";
          fail_color = "rgb(${base08})";
          font_color = "rgb(${base07})";
          fade_on_empty = false;
          rounding = 5;
          halign = "center";
          valign = "center";
        };
      };
    };
  };
}
