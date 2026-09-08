{
  flake.homeModules.ghostty = {config, ...}: {
    programs.ghostty = {
      enable = true;
      settings = {
        background-blur = true;
        background-opacity = 0.9;
        background-opacity-cells = true;
        confirm-close-surface = false;
        cursor-style = "block";
        font-family = "JetbrainsMono Nerd Font";
        font-size = 13;
        resize-overlay = "never";
        theme = "one-dark";
        window-padding-x = 10;
        window-padding-y = 10;
      };
      themes = {
        one-dark = with config.colorScheme.palette; {
          background = base00;
          cursor-color = base05;
          foreground = base07;
          selection-background = base05;
          selection-foreground = base00;

          palette = [
            "0=#${base00}"
            "10=#${base0B}"
            "11=#${base09}"
            "12=#${base0D}"
            "13=#${base0E}"
            "14=#${base0C}"
            "15=#${base05}"
            "1=#${base08}"
            "2=#${base0B}"
            "3=#${base0A}"
            "4=#${base0D}"
            "5=#${base0E}"
            "6=#${base0C}"
            "7=#${base07}"
            "8=#${base04}"
            "9=#${base0F}"
          ];
        };
      };
    };
  };
}
