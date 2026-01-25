{
  lib,
  config,
  pkgs,
  ...
}: let
  cfg = config.custom.programs.davinci-resolve;
in {
  options.custom.programs.davinci-resolve = {
    enable = lib.mkEnableOption "davinci-resolve";
  };

  config = lib.mkIf cfg.enable {
    hardware.graphics.extraPackages = with pkgs; [
      rocmPackages.clr.icd
    ];

    environment.systemPackages = with pkgs; [
      davinci-resolve
    ];
  };
}
