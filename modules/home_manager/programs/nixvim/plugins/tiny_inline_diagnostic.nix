{
  programs.nixvim.plugins.tiny-inline-diagnostic = {
    enable = true;
    settings = {
      options = {
        show_source.enabled = true;
        use_icons_from_diagnostic = true;
      };
      preset = "simple";
    };
  };
}
