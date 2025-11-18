{
  programs.nixvim.plugins.which-key = {
    enable = true;

    settings = {
      delay = 0;
      spec = [
        {
          __unkeyed = "<leader>s";
          group = "Search";
        }
        {
          __unkeyed = "<leader>t";
          group = "Toggle";
        }
        {
          __unkeyed = "<leader>h";
          group = "Git Hunk";
        }
        {
          __unkeyed = "gr";
          group = "LSP";
        }
      ];
    };
  };
}
