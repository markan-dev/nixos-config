{
  lib,
  config,
  ...
}: let
  cfg = config.custom.programs.zed-editor;
in {
  config = lib.mkIf cfg.enable {
    programs.zed-editor.userSettings = {
      theme = "One Dark";
      "experimental.theme_overrides" = with config.colorScheme.palette; {
        "background" = "#${base00}CC";
        "background.appearance" = "transparent";
        "editor.background" = "#00000000";
        "editor.gutter.background" = "#00000000";
        "panel.background" = "#00000000";
        "status_bar.background" = "#${base00}CC";
        "tab.active_background" = "#00000000";
        "tab_bar.background" = "#00000000";
        "terminal.ansi.black" = "#${base00}";
        "terminal.ansi.blue" = "#${base0D}";
        "terminal.ansi.bright_black" = "#${base04}";
        "terminal.ansi.bright_blue" = "#${base0D}";
        "terminal.ansi.bright_cyan" = "#${base0C}";
        "terminal.ansi.bright_green" = "#${base0B}";
        "terminal.ansi.bright_magenta" = "#${base0E}";
        "terminal.ansi.bright_red" = "#${base0F}";
        "terminal.ansi.bright_white" = "#${base05}";
        "terminal.ansi.bright_yellow" = "#${base09}";
        "terminal.ansi.cyan" = "#${base0C}";
        "terminal.ansi.green" = "#${base0B}";
        "terminal.ansi.magenta" = "#${base0E}";
        "terminal.ansi.red" = "#${base08}";
        "terminal.ansi.white" = "#${base07}";
        "terminal.ansi.yellow" = "#${base0A}";
        "terminal.background" = "#00000000";
        "title_bar.background" = "#${base00}CC";
        "title_bar.inactive_background" = "#${base00}CC";
        "toolbar.background" = "#00000000";
      };
    };
  };
}
