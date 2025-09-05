{
  imports = [
    ./hardware-configuration.nix
  ];

  custom = {
    common.enable = true;

    hyprland = let
      internal = "eDP-1";
      external = "DP-1";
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
