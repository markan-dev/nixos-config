{
  lib,
  config,
  ...
}: let
  cfg = config.custom.services.tlp;
in {
  options.custom.services.tlp = {
    enable = lib.mkEnableOption "tlp";
    optimizations = lib.mkOption {default = {};};

    battery = {
      maxCapacity = lib.mkOption {default = 100;};
      names = lib.mkOption {default = [];};
    };
  };

  config = lib.mkIf cfg.enable {
    services = {
      power-profiles-daemon.enable = lib.mkForce false;

      tlp = {
        enable = true;

        settings = with builtins; let
          createBatteryTreshold = maxCapacity: name: {
            "START_CHARGE_THRESH_${name}" = lib.max (maxCapacity - 9) 10;
            "STOP_CHARGE_THRESH_${name}" = maxCapacity + 1;
          };

          createBatteryTresholds = {
            names,
            maxCapacity,
            ...
          }:
            names
            |> map (createBatteryTreshold maxCapacity)
            |> foldl' (acc: elem: acc // elem) {};

          mkOptimization = prefix: {
            ac,
            bat,
          }: {
            "${prefix}_ON_AC" = ac;
            "${prefix}_ON_BAT" = bat;
          };

          mkOptimizations = optimizations:
            optimizations
            |> lib.mapAttrsToList mkOptimization
            |> foldl' (acc: elem: acc // elem) {};
        in
          {
            RESTORE_THRESHOLDS_ON_BAT = 1;
          }
          // mkOptimizations cfg.optimizations
          // lib.optionalAttrs cfg.battery.enable (
            createBatteryTresholds cfg.battery
          );
      };
    };
  };
}
