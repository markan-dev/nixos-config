{
  programs.nixvim.plugins.which-key = {
    enable = true;

    settings = {
      delay = 0;
      spec = [
        {
          __unkeyed-1 = "<leader>s";
          group = "[S]earch";
        }
      ];
    };
  };
}
