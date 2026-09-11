{
  flake.homeModules.hyprlock = {
    programs.hyprlock = {
      enable = true;
      settings = {
        animations.enabled = false;

        background = {
          blur_passes = 3;
          blur_size = 3;
        };

        general = {
          hide_cursor = true;
          ignore_empty_input = true;
        };

        label = {
          text = ''cmd[update:1000] echo "$USER $TIME"'';
          halign = "center";
          position = "0, 60";
          valign = "center";
        };

        input-field = {
          fade_on_empty = false;
          fail_text = "<b>$FAIL</b>";
          halign = "center";
          outline_thickness = 2;
          placeholder_text = "<b>Input Password...</b>";
          rounding = 10;
          size = "300, 45";
          valign = "center";
        };
      };
    };
  };
}
