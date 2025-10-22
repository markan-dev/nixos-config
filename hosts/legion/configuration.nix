{pkgs, ...}: {
  imports = [
    ./hardware-configuration.nix
  ];

  environment.loginShellInit = ''
    rfkill unblock bluetooth
  '';

  hardware.graphics.extraPackages = with pkgs; [
    rocmPackages.clr.icd
  ];

  custom = {
    common.enable = true;
    timeZone = "Europe/Warsaw";
    users = ["maro"];
    packages = with pkgs; [
      android-studio
      davinci-resolve
      freecad
      prismlauncher
    ];

    unfreePackages = [
      "7zz"
      "android-studio-stable"
      "davinci-resolve"
      "steam"
      "steam-unwrapped"
    ];

    hardware.nvidia = {
      enable = false;
      prime = {
        enable = true;

        buses = {
          nvidia = "PCI:1:0:0";
          amdgpu = "PCI:34:0:0";
        };
      };
    };

    programs = {
      steam.enable = true;

      hyprland = let
        internal = "eDP-1";
        external = "DP-1";
        mode = "highrr";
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
  };
}
