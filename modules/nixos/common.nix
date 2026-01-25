{
  lib,
  config,
  pkgs,
  ...
}: let
  cfg = config.custom.common;
in {
  options.custom.common = {
    enable = lib.mkEnableOption "common";
  };

  config = lib.mkIf cfg.enable {
    security.polkit.enable = true;

    boot.loader = {
      systemd-boot.enable = true;
      efi.canTouchEfiVariables = true;
    };

    environment.sessionVariables = {
      NIXOS_OZONE_WL = 1;
    };

    fonts.packages = with pkgs; [
      liberation_ttf
      noto-fonts
    ];

    hardware = {
      bluetooth.enable = true;

      graphics = {
        enable = true;
        enable32Bit = true;
      };
    };

    custom = {
      disko.enable = true;
      homeManager.enable = true;

      programs = {
        docker.enable = true;
        fish.enable = true;
        hyprland.enable = true;
        obs-studio.enable = true;
        vial.enable = true;

        networkmanager = {
          enable = true;
          iwd = true;
        };
      };

      services = {
        pipewire.enable = true;
        printing.enable = true;
        udiskie.enable = true;
      };
    };
  };
}
