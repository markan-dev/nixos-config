{
  programs.nixvim.plugins.toggleterm = {
    enable = true;
    settings = {
      float_opts = {
        border = "rounded";
        height = 32;
        width = 128;
      };
    };
  };
}
