{
  programs.nixvim.plugins.gitsigns = {
    enable = true;
    settings = {
      current_line_blame_opts = {
        delay = 0;
      };
      signs = {
        add.text = "▌";
        change.text = "▌";
        changedelete.text = "▌";
        delete.text = "🬼";
        topdelete.text = "🭗";
        untracked.text = "▌";
      };
      signs_staged = {
        add.text = "▏";
        change.text = "▏";
        changedelete.text = "▏";
        delete.text = "🬼";
        topdelete.text = "🭗";
        untracked.text = "▏";
      };
    };
  };
}
