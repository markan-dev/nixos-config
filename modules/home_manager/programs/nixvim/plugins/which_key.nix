{
  programs.nixvim.plugins.which-key = {
    enable = true;

    settings = {
      delay = 0;
      spec = [
        {
          __unkeyed-1 = "<leader>s";
          group = "Search";
        }
        {
          __unkeyed-1 = "<leader>t";
          group = "Toggle";
        }
        {
          __unkeyed-1 = "<leader>h";
          group = "Git Hunk";
        }
        {
          __unkeyed-1 = "gr";
          group = "LSP";
        }
      ];
    };
  };
}
