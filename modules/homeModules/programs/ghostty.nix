{
  flake.homeModules.ghostty = {
    programs.ghostty = {
      enable = true;
      settings = {
        confirm-close-surface = false;
        gtk-single-instance = false;
        resize-overlay = "never";
        window-padding-x = 10;
        window-padding-y = 10;
        keybind = [
          "ctrl+shift++=increase_font_size:1"
          "ctrl+enter=unbind"
        ];
      };
    };
  };
}
