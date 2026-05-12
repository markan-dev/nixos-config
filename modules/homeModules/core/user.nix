{
  flake.homeModules.user = {
    config,
    lib,
    ...
  }: {
    options.prefs = {
      user = {
        username = lib.mkOption {};
        terminal = lib.mkOption {};
        terminalEditor = lib.mkOption {};
        fontFamily = lib.mkOption {};
        wallpaper = lib.mkOption {};
        dirs = lib.mkOption {default = [];};
      };
    };

    config = let
      mkDir = dirname: "mkdir -p ${dirname}";
    in let
      cfg = config.prefs.user;
      homeDirectory = "/home/${cfg.username}";
    in {
      home = {
        inherit homeDirectory;
        username = cfg.username;

        activation.dirs = lib.hm.dag.entryAfter ["writeBoundary"] (
          cfg.dirs |> map mkDir |> lib.concatLines
        );

        sessionVariables = {
          TERMINAL = cfg.terminal;
          EDITOR = cfg.terminalEditor;
          VISUAL = cfg.terminalEditor;
          NIX_BUILD_CORES = 0;
          WALLPAPER = "${homeDirectory}/.config/wallpaper.png";
        };
      };

      xdg.configFile."wallpaper.png".source = cfg.wallpaper;

      gtk = {
        enable = true;
        font.name = cfg.fontFamily;
      };

      home.stateVersion = "25.05";
    };
  };
}
