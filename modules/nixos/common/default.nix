{
  lib,
  config,
  ...
}: let
  cfg = config.custom.common;
in {
  options.custom.common = {
    enable = lib.mkEnableOption "common";
  };

  imports = [
    ./disko.nix
  ];

  config = lib.mkIf cfg.enable {
    security.polkit.enable = true;

    boot.loader = {
      systemd-boot.enable = true;
      efi.canTouchEfiVariables = true;
    };

    hardware = {
      bluetooth.enable = true;

      graphics = {
        enable = true;
        enable32Bit = true;
      };
    };

    programs = {
      fish.enable = true;
    };

    services = {
      blueman.enable = true;
      openssh.enable = true;
      udisks2.enable = true;
    };

    custom = {
      homeManager.enable = true;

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
  };
}
