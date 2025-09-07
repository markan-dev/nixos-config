{
  lib,
  config,
  pkgs,
  ...
}: let
  cfg = config.custom;
in {
  options.custom = {
    hostName = lib.mkOption {};
    timeZone = lib.mkOption {};
    unfreePackages = lib.mkOption {default = [];};
  };

  imports = [
    ./common
    ./graphics
    ./home_manager.nix
    ./programs
    ./services
    ./users.nix
  ];

  config = with builtins; {
    time.timeZone = cfg.timeZone;
    networking.hostName = cfg.hostName;
    system.stateVersion = "25.05";

    nixpkgs.config.allowUnfreePredicate = pkg: elem (lib.getName pkg) cfg.unfreePackages;

    environment.sessionVariables = {
      NIXOS_OZONE_WL = 1;
    };

    fonts.packages = with pkgs; [
      liberation_ttf
      noto-fonts
    ];

    nix.settings = {
      experimental-features = [
        "nix-command"
        "flakes"
        "pipe-operators"
      ];
      auto-optimise-store = true;
    };
  };
}
