{
  imports = [
    ./hardware-configuration.nix
  ];

  custom = {
    graphics.nvidia.enable = true;

    common = {
      enable = true;
      disko = true;
    };

    hyprland =
      let
        internal = "eDP-2";
        external = "DP-3";
      in
      {

        monitors = [
          {
            output = internal;
            mode = "highrr";
            position = "0x0";
          }
          {
            output = external;
            mode = "highrr";
            position = "-1920x0";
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
