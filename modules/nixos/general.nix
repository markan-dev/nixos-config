{ config, ... }:
let
  cfg = config.custom;
in
{
  time.timeZone = cfg.timeZone;

  networking.hostName = cfg.hostName;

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
