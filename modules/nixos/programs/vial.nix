{
  lib,
  config,
  pkgs,
  ...
}: let
  cfg = config.custom.programs.vial;
in {
  options.custom.programs.vial = {
    enable = lib.mkEnableOption "vial";
  };

  config = lib.mkIf cfg.enable {
    environment.systemPackages = with pkgs; [
      vial
    ];

    services.udev = {
      packages = with pkgs; [
        qmk-udev-rules
        vial
      ];
    };
  };
}
