{
  lib,
  config,
  ...
}: let
  cfg = config.custom.programs.zed-editor;
in {
  config = lib.mkIf cfg.enable {
    programs.zed-editor.userSettings = {
      collaboration_panel.button = false;
      debugger.button = false;
      features.edit_prediction_provider = "none";
      git_panel.button = false;
      notification_panel.button = false;
      outline_panel.button = false;
      preview_tabs.enabled = false;
      scrollbar.show = "never";
      search.button = false;
      vim_mode = false;

      terminal = {
        toolbar.breadcrumbs = false;
        button = false;
      };

      project_panel = {
        button = false;
        sticky_scroll = false;
      };

      tab_bar = {
        show = false;
        show_nav_history_buttons = false;
        show_tab_bar_buttons = false;
      };

      toolbar = {
        quick_actions = false;
        selections_menu = false;
      };

      telemetry = {
        metrics = false;
        diagnostics = false;
      };

      agent = {
        enabled = false;
        button = false;
      };
    };
  };
}
