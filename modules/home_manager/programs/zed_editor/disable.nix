{
  lib,
  config,
  ...
}: let
  cfg = config.custom.programs.zed-editor;
in {
  config = lib.mkIf cfg.enable {
    programs.zed-editor.userSettings = {
      auto_update = false;
      collaboration_panel.button = false;
      debugger.button = false;
      features.edit_prediction_provider = "none";
      git_panel.button = false;
      notification_panel.button = false;
      outline_panel.button = false;
      preview_tabs.enabled = false;
      scrollbar.show = "never";
      search.button = false;
      status_bar.cursor_position_button = false;
      vim_mode = false;

      terminal = {
        button = false;
        toolbar.breadcrumbs = false;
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
        diagnostics = false;
        metrics = false;
      };

      title_bar = {
        show_sign_in = false;
        show_onboarding_banner = false;
      };

      agent = {
        enabled = false;
        button = false;
      };
    };
  };
}
