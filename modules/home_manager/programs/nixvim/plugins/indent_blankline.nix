{
  programs.nixvim.plugins.indent-blankline = {
    enable = true;

    settings = {
      indent.char = "▏";
      scope.show_end = false;
    };
  };
}
