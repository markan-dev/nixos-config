{
  programs.nixvim.plugins = {
    ts-autotag.enable = true;
    lsp = {
      servers = {
        superhtml.enable = true;
      };
    };
  };
}
