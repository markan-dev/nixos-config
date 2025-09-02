{ lib, inputs, ... }:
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
    ./general.nix
    ./home_manager.nix
    ./programs
    ./services
    ./users.nix
  ];
}
