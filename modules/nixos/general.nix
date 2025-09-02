{ config, ... }:
let
  cfg = config.custom;
in
{
  time.timeZone = cfg.timeZone;
  security.polkit.enable = true;
  networking.hostName = cfg.hostName;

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

  environment.sessionVariables = {
    NIXOS_OZONE_WL = 1;
  };
}
