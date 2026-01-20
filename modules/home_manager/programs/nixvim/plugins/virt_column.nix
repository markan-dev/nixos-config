{
  lib,
  config,
  ...
}: let
  cfg = config.custom.programs.nixvim;
in {
  programs.nixvim.plugins.virt-column = lib.mkIf cfg.enable {
    enable = true;
    settings.char = "▏";
  };
}
