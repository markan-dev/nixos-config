{
  flake.nixosModules.host = {
    lib,
    config,
    ...
  }: {
    options.prefs = {
      host = {
        unfreePackages = lib.mkOption {default = [];};
      };
    };

    config = let
      cfg = config.prefs.host;
    in {
      boot.loader = {
        systemd-boot.enable = true;
        efi.canTouchEfiVariables = true;
      };

      nixpkgs.config.allowUnfreePredicate = pkg: builtins.elem (lib.getName pkg) cfg.unfreePackages;

      nix.settings = {
        auto-optimise-store = true;
        experimental-features = [
          "nix-command"
          "flakes"
          "pipe-operators"
        ];
      };

      system.stateVersion = "25.05";
    };
  };
}
