{
  lib,
  config,
  ...
}: let
  cfg = config.custom.programs.nixvim;
in {
  programs.nixvim.plugins.neogit = lib.mkIf cfg.enable {
    enable = true;
    settings = {
      commit_popup = {
        kind = "floating";
      };
      integrations = {
        diffview = true;
      };
      disable_builtin_notifications = true;
      disable_commit_confirmation = true;
      kind = "floating";
      popup = {
        kind = "floating";
      };
      preview_buffer = {
        kind = "floating";
      };
    };
  };
}
