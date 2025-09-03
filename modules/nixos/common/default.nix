{
  lib,
  config,
  pkgs,
  ...
}:
let
  cfg = config.custom.common;
in
{
  options.custom.common = {
    enable = lib.mkEnableOption "common";
  };

  imports = [
    ./disko.nix
  ];

  config =
    with builtins;
    lib.mkIf cfg.enable {
      security.polkit.enable = true;

      nixpkgs.config.allowUnfreePredicate =
        pkg:
        elem (lib.getName pkg) [
          "android-studio-stable"
          "nvidia-settings"
          "nvidia-x11"
        ];

      fonts.packages = with pkgs; [
        liberation_ttf
        nerd-fonts.jetbrains-mono
        noto-fonts
      ];

      environment.sessionVariables = {
        NIXOS_OZONE_WL = 1;
      };

      boot.loader = {
        systemd-boot.enable = true;
        efi.canTouchEfiVariables = true;
      };

      hardware = {
        bluetooth.enable = true;
        graphics.enable = true;
      };

      nix.settings = {
        experimental-features = [
          "nix-command"
          "flakes"
          "pipe-operators"
        ];
        auto-optimise-store = true;
      };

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
