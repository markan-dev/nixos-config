{
  lib,
  config,
  ...
}: let
  cfg = config.custom.programs.element-desktop;
in {
  options.custom.programs.element-desktop = {
    enable = lib.mkEnableOption "element-desktop";
  };

  config = lib.mkIf cfg.enable {
    programs.element-desktop = {
      enable = true;

      settings = let
        theme = {
          name = "custom-theme";
          is_dark = true;
          colors = with config.colorScheme.palette; {
            accent-color = "#${base00}";
            primary-color = "#${base0D}";
            warning-color = "#${base08}";
            sidebar-color = "#${base01}";
            roomlist-background-color = "#${base00}";
            roomlist-text-color = "#ffffff";
            roomlist-text-secondary-color = "#${base00}";
            roomlist-highlights-color = "#${base0D}";
            roomlist-separator-color = "#${base07}";
            timeline-background-color = "#${base00}";
            timeline-text-color = "#ffffff";
            timeline-text-secondary-color = "#${base07}";
            timeline-highlights-color = "#${base00}";
          };
        };
      in {
        default_theme = "theme";
        setting_defaults.custom_themes = [theme];
      };
    };
  };
}
