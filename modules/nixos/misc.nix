{ lib, config, ... }:
let
  cfg = config.custom.misc;
in
{
  options.custom.misc = {
    enable = lib.mkEnableOption "misc";
  };

  config = lib.mkIf cfg.enable {
    security.polkit.enable = true;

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
  };
}
