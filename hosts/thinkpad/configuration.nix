{
  imports = [
    ./hardware-configuration.nix
  ];

  custom = {
    common.enable = true;
    timeZone = "Europe/Warsaw";
    users = ["maro"];

    unfreePackages = [
      "android-studio-stable"
      "steam"
      "steam-unwrapped"
    ];

    programs = {
      steam.enable = true;

      hyprland = let
        internal = "eDP-1";
        external = "DP-1";
        mode = "preferred";
      in {
        monitors = {
          ${internal} = {
            inherit mode;
            position = "auto";
          };
          ${external} = {
            inherit mode;
            position = "auto-left";
          };
          "" = {
            inherit mode;
            position = "auto-right";
          };
        };

        workspaceMonitors = {
          "1" = external;
          "2" = external;
          "3" = external;
          "4" = external;
          "5" = internal;
        };
      };
    };

    services.tlp = {
      enable = false;

      battery = {
        maxCapacity = 80;

        names = [
          "BAT0"
          "BAT1"
        ];
      };

      optimizations = {
        CPU_BOOST = {
          ac = 1;
          bat = 0;
        };
        CPU_ENERGY_PERF_POLICY = {
          ac = "performance";
          bat = "power";
        };
        CPU_HWP_DYN_BOOST = {
          ac = 1;
          bat = 0;
        };
        CPU_SCALING_GOVERNOR = {
          ac = "performance";
          bat = "powersave";
        };
        PLATFORM_PROFILE = {
          ac = "performance";
          bat = "low-power";
        };
      };
    };
  };
}
