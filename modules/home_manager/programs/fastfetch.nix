{
  lib,
  config,
  pkgs,
  ...
}:
let
  cfg = config.custom.programs.fastfetch;
in
{
  options.custom.programs.fastfetch = {
    enable = lib.mkEnableOption "fastfetch";
  };

  config = lib.mkIf cfg.enable {
    programs.fastfetch = {
      enable = true;
      package = pkgs.fastfetchMinimal;

      settings = {
        modules = [
          "title"
          "separator"
          "break"
          "os"
          "host"
          "uptime"
          "break"
          "packages"
          "monitor"
          "cpu"
          "gpu"
          "memory"
          "disk"
          "battery"
          "break"
          "break"
          "colors"
        ];
      };
    };
  };
}
