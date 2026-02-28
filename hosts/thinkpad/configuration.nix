{
  imports = [
    ./hardware-configuration.nix
  ];

  programs = {
    zed-editor.enable = true;
  };

  custom = {
    common.enable = true;
    timeZone = "Europe/Warsaw";
    users = ["maro"];

    unfreePackages = [
      "7zz"
    ];

    programs = {
      hyprland = let
        internal = "eDP-1";
        external = "DP-1";
      in {
        monitors = {
          "" = {
            mode = "preferred";
            position = "auto-left";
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
