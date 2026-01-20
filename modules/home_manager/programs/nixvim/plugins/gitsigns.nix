{
  lib,
  config,
  ...
}: let
  cfg = config.custom.programs.nixvim;
in {
  programs.nixvim.plugins.gitsigns = lib.mkIf cfg.enable {
    enable = true;
    settings = {
      current_line_blame_opts.delay = 0;
      signs = {
        add.text = "▌";
        change.text = "▌";
        changedelete.text = "▌";
        delete.text = "▌";
        topdelete.text = "▌";
        untracked.text = "▌";
      };
      signs_staged = {
        add.text = "▌";
        change.text = "▌";
        changedelete.text = "▌";
        delete.text = "▌";
        topdelete.text = "▌";
        untracked.text = "▌";
      };
    };
  };
}
