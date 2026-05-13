{
  flake.homeModules.hyprlock = {
    config,
    lib,
    ...
  }: {
    options.prefs = {
      hyprlock.fontFamily = lib.mkOption {};
    };

    config = let
      cfg = config.prefs.hyprlock;
    in {
      programs.hyprlock = {
        enable = true;
        settings = with config.colorScheme.palette; {
          animations.enabled = false;

          background = {
            path = "$WALLPAPER";
            blur_passes = 3;
            blur_size = 3;
          };

          general = {
            fail_timeout = 2000;
            hide_cursor = true;
            ignore_empty_input = true;
          };

          label = {
            text = ''
              cmd[update:1000] echo "${config.home.username} $TIME"
            '';
            color = "rgb(${base07})";
            font_family = cfg.fontFamily;
            font_size = 24;
            halign = "center";
            position = "0, 60";
            valign = "center";
          };

          input-field = {
            check_color = "rgb(${base0A})";
            fade_on_empty = false;
            fail_color = "rgb(${base08})";
            fail_text = "<b>$FAIL</b>";
            font_color = "rgb(${base07})";
            font_family = cfg.fontFamily;
            halign = "center";
            inner_color = "rgb(${base00})";
            outer_color = "rgb(${base0D})";
            outline_thickness = 2;
            placeholder_text = "<b>Input Password...</b>";
            rounding = 10;
            size = "300, 45";
            valign = "center";
          };
        };
      };
    };
  };
}
