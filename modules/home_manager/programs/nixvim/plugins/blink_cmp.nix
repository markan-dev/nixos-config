{
  programs.nixvim.plugins = {
    friendly-snippets.enable = true;
    lazydev.enable = true;
    lualine.enable = true;
    luasnip.enable = true;
    blink-cmp = {
      enable = true;

      settings = {
        snippets.preset = "luasnip";
        signature.enabled = true;
        completion = {
          accept.auto_brackets.enabled = true;
          documentation.auto_show = true;
        };
        sources = {
          default = [
            "lsp"
            "path"
            "snippets"
            "lazydev"
          ];
          providers = {
            lazydev = {
              name = "LazyDev";
              module = "lazydev.integrations.blink";
              score_offset = 100;
            };
          };
        };
      };
    };
  };
}
