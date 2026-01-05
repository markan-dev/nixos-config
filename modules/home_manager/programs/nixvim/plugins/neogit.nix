{
  programs.nixvim.plugins.neogit = {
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
