{pkgs, ...}: {
  imports = [
    ./hardware-configuration.nix
  ];

  environment.loginShellInit = ''
    rfkill unblock bluetooth
  '';

  custom = {
    common.enable = true;
    timeZone = "Europe/Warsaw";
    users = ["maro"];
    packages = with pkgs; [
      android-studio
      prismlauncher
    ];

    unfreePackages = [
      "7zz"
      "android-studio-stable"
      "steam"
      "steam-unwrapped"
    ];

    hardware.nvidia = {
      enable = false;
      buses = {
        nvidia = "PCI:1:0:0";
        amdgpu = "PCI:34:0:0";
      };
    };

    programs = {
      steam.enable = true;

      hyprland = let
        internal = "eDP-1";
        external = "DP-1";
      in {
        monitors = {
          ${internal} = {
            position = "auto";
          };
          "" = {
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
  };
}
