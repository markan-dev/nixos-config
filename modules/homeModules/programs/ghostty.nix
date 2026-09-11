{
  flake.homeModules.ghostty = {
    config,
    lib,
    ...
  }: {
    options.prefs.ghostty = {
      fontFamily = lib.mkOption {};
    };

    config = let
      cfg = config.prefs.ghostty;
    in {
      programs.ghostty = {
        enable = true;
        settings = {
          confirm-close-surface = false;
          font-family = cfg.fontFamily;
          font-size = 13;
          gtk-single-instance = false;
          resize-overlay = "never";
          theme = "custom";
          window-padding-x = 10;
          window-padding-y = 10;
        };
        themes = {
          custom = with config.colorScheme.palette; {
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
  };
}
