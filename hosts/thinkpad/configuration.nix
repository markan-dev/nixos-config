{
  imports = [
    ./hardware-configuration.nix
  ];

  custom = {
    common = {
      enable = true;
      disko = true;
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
            mode = "preferred";
            position = "0x0";
          }
          {
            output = external;
            mode = "preferred";
            position = "-1920x0";
          }
          {
            output = "";
            mode = "preferred";
            position = "auto-right";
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

    battery = {
      criticalCapacity = 10;
      maxCapacity = 80;

      names = [
        "BAT0"
        "BAT1"
      ];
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
