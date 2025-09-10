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
    documentation.man.generateCaches = false;
    programs.fish.enable = true;
    security.polkit.enable = true;
    services.openssh.enable = true;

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
        udiskie.enable = true;
      };
    };
  };
}
