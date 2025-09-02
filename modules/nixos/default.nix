{
  lib,
  config,
  inputs,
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
      criticalCapacity = lib.mkOption { };
      maxCapacity = lib.mkOption { };
      names = lib.mkOption { };
    };
  };

  imports = [
    inputs.home-manager.nixosModules.default
    ./home_manager.nix
    ./misc.nix
    ./programs
    ./services
    ./users.nix
  ];

  config = {
    time.timeZone = cfg.timeZone;
    networking.hostName = cfg.hostName;
  };
}
