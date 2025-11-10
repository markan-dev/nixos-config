{
  programs.nixvim.plugins = {
    blink-cmp = {
      enable = false;

      settings = {
        snippets.preset = "luasnip";
        signature.enabled = true;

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
