{
  flake.homeModules.ghostty = {
    programs.ghostty = {
      enable = true;
      settings = {
        confirm-close-surface = false;
        gtk-single-instance = false;
        resize-overlay = "never";
        theme = "custom";
        window-padding-x = 10;
        window-padding-y = 10;
      };
    };
  };
}
