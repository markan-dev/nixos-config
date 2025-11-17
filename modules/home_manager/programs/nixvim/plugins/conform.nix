{
  programs.nixvim.plugins.conform-nvim = {
    enable = true;
    settings = {
      format_on_save = ''
        {
          timeout_ms = 300,
          lsp_format = "fallback",
        }
      '';
    };
  };
}
