{
  imports = [
    ./hardware-configuration.nix
  ];

  custom = {
    graphics.nvidia = {
      enable = true;
      prime = {
        enable = true;
        offload = true;
        buses = {
          nvidia = "PCI:1:0:0";
          amdgpu = "PCI:34:0:0";
        };
      };
    };
    common.enable = true;

    hyprland = let
      internal = "eDP-2";
      external = "DP-3";
    in {
      monitors = [
        {
          output = internal;
          mode = "highrr";
          position = "auto";
        }
        {
          output = external;
          mode = "highrr";
          position = "auto-left";
        }
        {
          output = "";
          mode = "highrr";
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
  };
}
