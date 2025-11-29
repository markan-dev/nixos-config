{
  programs.nixvim = {
    plugins = {
      conform-nvim = {
        settings = {
          formatters_by_ft.lua = {
            lsp_format = "prefer";
          };
        };
      };
      lsp = {
        servers = {
          lua_ls.enable = true;
        };
      };
    };
  };
}
