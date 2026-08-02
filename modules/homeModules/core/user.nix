{
  flake.homeModules.user = {
    config,
    lib,
    ...
  }: {
    options.prefs = {
      user = {
        dirs = lib.mkOption {default = [];};
        fontFamily = lib.mkOption {};
        terminal = lib.mkOption {};
        terminalEditor = lib.mkOption {};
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
          EDITOR = cfg.terminalEditor;
          NIX_BUILD_CORES = 0;
          TERMINAL = cfg.terminal;
          VISUAL = cfg.terminalEditor;
          WALLPAPER = "${homeDirectory}/.config/wallpaper.png";
        };
      };

      xdg.configFile."wallpaper.png".source = cfg.wallpaper;
      xdg.configFile."devshell".source = ../../../devshell;

      gtk = {
        enable = true;
        font.name = cfg.fontFamily;
      };

      home.stateVersion = "25.05";
    };
  };
}
