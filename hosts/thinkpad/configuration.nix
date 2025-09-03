{
  imports = [
    ../common
    ./hardware-configuration.nix
  ];

  custom = {
    battery = {
      criticalCapacity = 10;
      maxCapacity = 80;

      names = [
        "BAT0"
        "BAT1"
      ];
    };

    hyprland =
      let
        internal = "eDP-1";
        external = "DP-1";
      in
      {

        monitors = [
          {
            output = internal;
            mode = "1920x1080@165";
            position = "0x0";
          }
          {
            output = external;
            mode = "1920x1080@144";
            position = "-1920x0";
          }
          {
            output = "";
            mode = "preferred";
            position = "auto";
          }
        ];

        workspaceMonitors = {
          "1" = external;
          "2" = external;
          "3" = external;
          "4" = external;
          "5" = internal;
        };
      };

    services = {
      tlp = {
        enable = true;
        optimizations = {
          CPU_BOOST = {
            ac = 1;
            bat = 1;
          };
          CPU_ENERGY_PERF_POLICY = {
            ac = "performance";
            bat = "performance";
          };
          CPU_HWP_DYN_BOOST = {
            ac = 1;
            bat = 1;
          };
          CPU_SCALING_GOVERNOR = {
            ac = "performance";
            bat = "performance";
          };
          PLATFORM_PROFILE = {
            ac = "performance";
            bat = "performance";
          };
        };
      };
    };
  };
}
