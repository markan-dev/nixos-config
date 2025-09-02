{
  lib,
  config,
  pkgs,
  ...
}:
let
  cfg = config.custom.programs.hyprpicker;
in
{
  options.custom.programs.hyprpicker = {
    enable = lib.mkEnableOption "hyprpicker";
  };

  config = lib.mkIf cfg.enable {
    home.packages = with pkgs; [
      hyprpicker
      wl-clipboard
    ];
  };
}
