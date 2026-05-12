{
  flake.nixosModules.host = {
    lib,
    config,
    ...
  }: {
    options.prefs = {
      unfreePackages = lib.mkOption {default = [];};
    };

    config = {
      security.polkit.enable = true;
      services.udisks2.enable = true;

      nixpkgs.config.allowUnfreePredicate = pkg:
        builtins.elem (lib.getName pkg) config.prefs.unfreePackages;

      nix.settings = {
        experimental-features = [
          "nix-command"
          "flakes"
          "pipe-operators"
        ];
        auto-optimise-store = true;
      };

      system.stateVersion = "25.05";
    };
  };
}
