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
        "background" = "#${base00}";
        "editor.background" = "#${base00}";
        "editor.gutter.background" = "#${base00}";
        "elevated_surface.background" = "#${base00}";
        "info.background" = "#${base00}";
        "panel.background" = "#${base00}";
        "panel.overlay_background" = "#${base00}";
        "status_bar.background" = "#${base00}";
        "tab.active_background" = "#${base00}";
        "tab.inactive_background" = "#${base00}";
        "tab_bar.background" = "#${base00}";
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
        "title_bar.background" = "#${base00}";
        "title_bar.inactive_background" = "#${base00}";
        "toolbar.background" = "#${base00}";
      };
    };
  };
}
