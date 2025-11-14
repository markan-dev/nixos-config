{
  programs.nixvim.plugins = {
    friendly-snippets.enable = true;
    lazydev.enable = true;
    blink-cmp = {
      enable = true;

      settings = {
        signature.enabled = true;
        completion.documentation = {
          auto_show = true;
          auto_show_delay_ms = 0;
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
