{
  flake.homeModules.user = {
    config,
    osConfig,
    lib,
    pkgs,
    ...
  }: {
    options.prefs = {
      user = {
        username = lib.mkOption {};
        terminal = lib.mkOption {};
        editor = lib.mkOption {};
        fontFamily = lib.mkOption {};
        dirs = lib.mkOption {default = [];};
      };
    };

    config = let
      mkDir = dirname: "mkdir -p ${dirname}";
    in
      with config.prefs.user; {
        home = {
          inherit username;
          homeDirectory = "/home/${username}";

          activation.dirs = lib.hm.dag.entryAfter ["writeBoundary"] (
            dirs |> map mkDir |> lib.concatLines
          );

          sessionVariables = {
            TERMINAL = terminal;
            EDITOR = editor;
          };

          packages = [
            pkgs.wl-clip-persist
          ];
        };

        gtk = {
          enable = true;
          font.name = fontFamily;
        };

        home.stateVersion = osConfig.system.stateVersion;
      };
  };
}
