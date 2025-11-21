{
  programs.nixvim.plugins = {
    lsp = {
      servers = {
        typos_lsp.enable = true;
        harper_ls.enable = true;
      };
    };
  };
}
