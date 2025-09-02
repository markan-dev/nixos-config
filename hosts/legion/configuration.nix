{
  imports = [
    ./hardware-configuration.nix
    ./disko-config.nix
  ];

  programs = {
    fish.enable = true;
  };

  services = {
    openssh.enable = true;
    udisks2.enable = true;
  };

  custom = {
    homeManager.enable = true;
    timeZone = "Europe/Warsaw";
    users = [ "maro" ];
    misc.enable = true;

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

    programs = {
      hyprland.enable = true;

      networkmanager = {
        enable = true;
        iwd = true;
      };
    };

    services = {
      pipewire.enable = true;
      printing.enable = true;
    };
  };

  system.stateVersion = "25.05";
}
