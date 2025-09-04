{
  lib,
  config,
  ...
}: let
  cfg = config.custom.programs.wofi;
in {
  options.custom.programs.wofi = {
    enable = lib.mkEnableOption "wofi";
  };

  imports = [
    ./settings.nix
    ./style.nix
  ];

  config = lib.mkIf cfg.enable {
    programs.wofi.enable = true;
  };
}
