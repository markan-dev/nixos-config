{
  flake.homeModules.user = {
    config,
    lib,
    ...
  }: {
    options.prefs = {
      user = {
        dirs = lib.mkOption {default = [];};
        username = lib.mkOption {};
        wallpaper = lib.mkOption {};
      };
    };

    config = let
      cfg = config.prefs.user;
      homeDirectory = "/home/${cfg.username}";

      mkUserDirs = dirs:
        dirs |> map (dirname: "mkdir -p ${dirname}") |> lib.concatLines;
    in {
      home = {
        inherit homeDirectory;
        username = cfg.username;

        activation.dirs = lib.hm.dag.entryAfter ["writeBoundary"] (
          mkUserDirs cfg.dirs
        );

        sessionVariables = {
          WALLPAPER = "${homeDirectory}/.config/wallpaper.png";
        };
      };

      xdg.configFile = {
        "wallpaper.png".source = cfg.wallpaper;
        "devshell".source = ../../../devshell;
      };

      gtk = {
        enable = true;
        font.name = "JetBrainsMono Nerd Font";
      };

      home.stateVersion = "25.05";
    };
  };
}
