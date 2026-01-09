{
  programs.nixvim.plugins.oil = {
    enable = true;
    settings = {
      lsp_file_methods = {
        autosave_changes = true;
      };
      watch_for_changes = true;
      skip_confirm_for_simple_edits = true;
      prompt_save_on_select_new_entry = true;
    };
  };
}
