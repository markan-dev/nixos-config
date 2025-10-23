{
  lib,
  config,
  ...
}: let
  cfg = config.custom.programs.zed-editor;
  createUserKeymaps = lib.mapAttrsToList (
    context: bindings: {
      inherit context bindings;
    }
  );
in {
  config = lib.mkIf cfg.enable {
    programs.zed-editor.userKeymaps = createUserKeymaps {
      ProjectPanel = {
        "alt-q" = "project_panel::RemoveFromProject";
        "ctrl-left" = "project_panel::CollapseAllEntries";
      };
      Editor = {
        "alt-s" = "editor::SortLinesCaseSensitive";
      };
      Diagnostics = {
        "alt-w" = "diagnostics::ToggleWarnings";
      };
    };
  };
}
