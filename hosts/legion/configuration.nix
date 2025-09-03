{
  imports = [
    ../common
    ./hardware-configuration.nix
  ];

  custom = {
    hyprland =
      let
        internal = "eDP-1";
        external = "DP-3";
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
  };
}
