{
  flake.nixosModules.host = {
    lib,
    config,
    ...
  }: {
    options.prefs = {
      host = {
        unfreePackages = lib.mkOption {default = [];};
        timeZone = lib.mkOption {};
        hostName = lib.mkOption {};
      };
    };

    config = let
      cfg = config.prefs.host;
    in {
      time.timeZone = cfg.timeZone;
      networking.hostName = cfg.hostName;

      nixpkgs.config.allowUnfreePredicate = pkg:
        builtins.elem (lib.getName pkg) cfg.unfreePackages;

      nix.settings = {
        auto-optimise-store = true;
        experimental-features = [
          "nix-command"
          "flakes"
          "pipe-operators"
        ];
        trusted-users = [
          "root"
          "@wheel"
        ];
      };

      system.stateVersion = "25.05";
    };
  };
}
