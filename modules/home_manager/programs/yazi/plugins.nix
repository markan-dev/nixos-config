{
  lib,
  config,
  pkgs,
  ...
}: let
  cfg = config.custom.programs.yazi;
in {
  config = lib.mkIf cfg.enable {
    programs.yazi.plugins = with pkgs.yaziPlugins; {
      inherit
        chmod
        mount
        relative-motions
        sudo
        ;
    };
  };
}
