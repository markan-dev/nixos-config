{
  lib,
  config,
  pkgs,
  ...
}: let
  cfg = config.custom.programs.nixvim;
in {
  programs.nixvim = lib.mkIf cfg.enable {
    extraPackages = with pkgs; [
      mercurial
    ];

    plugins.diffview = {
      enable = true;
    };
  };
}
