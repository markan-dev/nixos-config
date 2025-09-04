{
  lib,
  config,
  ...
}: let
  cfg = config.custom;
in {
  options.custom = {
    hostName = lib.mkOption {};
    timeZone = lib.mkOption {};
    unfreePackages = lib.mkOption {default = [];};

    hyprland = {
      monitors = lib.mkOption {};
      workspaceMonitors = lib.mkOption {};
    };

    battery = {
      criticalCapacity = lib.mkOption {default = 10;};
      maxCapacity = lib.mkOption {default = 100;};
      names = lib.mkOption {default = [];};
    };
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
  };
}
