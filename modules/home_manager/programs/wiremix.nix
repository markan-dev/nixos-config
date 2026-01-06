{
  lib,
  config,
  pkgs,
  ...
}: let
  cfg = config.custom.programs.wiremix;
in {
  options.custom.programs.wiremix = {
    enable = lib.mkEnableOption "wiremix";
  };

  config = lib.mkIf cfg.enable {
    home.packages = with pkgs; [wiremix];
    xdg.configFile."wiremix/wiremix.toml".text = ''
      max_volume_percent = 100
      enforce_max_volume = true
      tab = "output"
    '';
  };
}
