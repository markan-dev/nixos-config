{
  programs.nixvim.plugins = {
    lsp = {
      servers = {
        ts_ls.enable = true;
        biome.enable = true;
      };
    };
  };
}
