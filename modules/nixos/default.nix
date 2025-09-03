{
  lib,
  config,
  pkgs,
  ...
}:
let
  cfg = config.custom;
in
{
  options.custom = {
    hostName = lib.mkOption { };
    timeZone = lib.mkOption { };

    hyprland = {
      monitors = lib.mkOption { };
      workspaceMonitors = lib.mkOption { };
    };

    battery = {
      criticalCapacity = lib.mkOption { default = 10; };
      maxCapacity = lib.mkOption { default = 100; };
      names = lib.mkOption { default = [ ]; };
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

  config = {
    time.timeZone = cfg.timeZone;
    networking.hostName = cfg.hostName;
    formatter = pkgs.nixfmt-rfc-style;
    system.stateVersion = "25.05";
  };
}
