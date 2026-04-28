{
  flake.homeModules.direnv = {
    lib,
    config,
    ...
  }: {
    options.prefs.direnv = {
      whitelist = lib.mkOption {};
    };

    config = let
      mkWhitelist = map (
        dir:
          if lib.hasPrefix "/" dir
          then dir
          else "${config.home.homeDirectory}/${dir}"
      );
    in {
      programs.direnv = {
        enable = true;
        nix-direnv.enable = true;
        config.whitelist.prefix = mkWhitelist config.prefs.direnv.whitelist;
      };
    };
  };
}
