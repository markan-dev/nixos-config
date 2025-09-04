{
  lib,
  config,
  ...
}: let
  cfg = config.custom.programs.zed-editor;
in {
  config = lib.mkIf cfg.enable {
    programs.zed-editor.userKeymaps = [
      {
        bindings = {
          "alt-q" = "project_panel::RemoveFromProject";
          "ctrl-left" = "project_panel::CollapseAllEntries";
        };
        context = "ProjectPanel";
      }
      {
        bindings = {
          "alt-s" = "editor::SortLinesCaseSensitive";
        };
        context = "Editor";
      }
    ];
  };
}
