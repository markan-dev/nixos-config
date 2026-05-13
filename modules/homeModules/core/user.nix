{self, ...}: {
  flake.homeModules.user = {
    config,
    lib,
    pkgs,
    ...
  }: {
    options.prefs = {
      user = {
        dirs = lib.mkOption {default = [];};
        flakeDir = lib.mkOption {};
        fontFamily = lib.mkOption {};
        terminal = lib.mkOption {};
        terminalEditor = lib.mkOption {};
        username = lib.mkOption {};
        wallpaper = lib.mkOption {};
      };
    };

    config = let
      pkgs' = self.packages.${pkgs.stdenv.hostPlatform.system};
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

        shellAliases = {
          nfu = "sudo nix flake update --flake ${cfg.flakeDir}";
          nos = "${lib.getExe pkgs.nh} os switch ${cfg.flakeDir} --accept-flake-config";
          nca = "${lib.getExe pkgs.nh} clean all";
          ids = "${lib.getExe pkgs'.init-dev-shell} ${cfg.flakeDir}";
        };

        sessionVariables = {
          EDITOR = cfg.terminalEditor;
          TERMINAL = cfg.terminal;
          VISUAL = cfg.terminalEditor;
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
