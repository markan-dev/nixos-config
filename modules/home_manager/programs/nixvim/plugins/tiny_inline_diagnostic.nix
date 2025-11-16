{
  programs.nixvim.plugins.tiny-inline-diagnostic = {
    enable = true;
    settings = {
      options.use_icons_from_diagnostic = true;
      preset = "simple";
    };
  };
}
