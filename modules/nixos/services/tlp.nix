{
  lib,
  config,
  ...
}:
let
  cfg = config.custom.services.tlp;
  battery = config.custom.battery;
in
{
  options.custom.services.tlp = {
    enable = lib.mkEnableOption "tlp";
    optimizations = lib.mkOption { default = { }; };
  };

  config = lib.mkIf cfg.enable {
    services = {
      power-profiles-daemon.enable = lib.mkForce false;
      tlp = {
        enable = true;
        settings =
          let
            createBatteryTreshold = maxCapacity: name: {
              "START_CHARGE_THRESH_${name}" = lib.max (maxCapacity - 9) battery.criticalCapacity;
              "STOP_CHARGE_THRESH_${name}" = maxCapacity + 1;
            };
            createBatteryTresholds =
              names: maxCapacity:
              names |> map (createBatteryTreshold maxCapacity) |> builtins.foldl' (acc: elem: acc // elem) { };
            mkOptimization =
              prefix:
              {
                ac,
                bat,
              }:
              {
                "${prefix}_ON_AC" = ac;
                "${prefix}_ON_BAT" = bat;
              };
            mkOptimizations =
              optimizations:
              optimizations |> lib.mapAttrsToList mkOptimization |> builtins.foldl' (acc: elem: acc // elem) { };
          in
          {
            RESTORE_DEVICE_STATE_ON_STARTUP = 1;
            RESTORE_THRESHOLDS_ON_BAT = 1;
          }
          // mkOptimizations cfg.optimizations
          // createBatteryTresholds battery.names battery.maxCapacity or 100;
      };
    };
  };
}
