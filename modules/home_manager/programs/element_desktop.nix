{
  lib,
  config,
  ...
}: let
  cfg = config.custom.programs.element-desktop;
  global = config.custom.global;
in {
  options.custom.programs.element-desktop = {
    enable = lib.mkEnableOption "element-desktop";
  };

  config = lib.mkIf cfg.enable {
    wayland.windowManager.hyprland.settings.windowrule = [
      "opacity 0.8, class:^Element$"
    ];

    programs.element-desktop = {
      enable = true;

      settings = let
        themeName = "custom-theme";
      in {
        default_theme = themeName;
        setting_defaults = {
          custom_themes = [
            {
              name = themeName;
              is_dark = true;
              fonts = {
                general = global.fontFamily;
                monospace = global.fontFamily;
              };
              colors = with config.colorScheme.palette; {
                accent-color = "#${base00}";
                primary-color = "#${base0D}";
                warning-color = "#${base08}";
                sidebar-color = "#${base01}";
                roomlist-background-color = "#${base00}";
                roomlist-text-color = "#eeeeee";
                roomlist-text-secondary-color = "#${base07}";
                roomlist-highlights-color = "#${base01}";
                roomlist-separator-color = "#${base04}";
                timeline-background-color = "#${base00}";
                timeline-text-color = "#eeeeee";
                timeline-text-secondary-color = "#${base07}";
                timeline-highlights-color = "#${base00}";
              };
            }
          ];
        };
      };
    };
  };
}
