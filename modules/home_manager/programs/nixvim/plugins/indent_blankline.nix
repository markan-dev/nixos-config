{
  programs.nixvim.plugins.indent-blankline = {
    enable = true;
    settings = {
      indent.char = "▏";
      exclude = {
        buftypes = [
          "terminal"
          "quickfix"
        ];
        filetypes = [
          ""
          "checkhealth"
          "dashboard"
          "help"
          "lspinfo"
          "TelescopePrompt"
          "TelescopeResults"
          "yaml"
        ];
      };
      scope = {
        show_end = false;
        show_exact_scope = true;
        show_start = false;
      };
    };
  };
}
