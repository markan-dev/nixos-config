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
          nud = "${lib.getExe pkgs'.nixos-update} ${cfg.flakeDir}";
          nrb = "${lib.getExe pkgs'.nixos-rebuild} ${cfg.flakeDir}";
          ncg = "${lib.getExe pkgs'.nix-collect-garbage}";
          nds = "${lib.getExe pkgs'.new-dev-shell} ${cfg.flakeDir}";
        };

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
