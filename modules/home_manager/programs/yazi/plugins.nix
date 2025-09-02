{
  lib,
  config,
  pkgs,
  ...
}:
let
  cfg = config.custom.programs.yazi;
in
{
  config = lib.mkIf cfg.enable {
    home.packages = with pkgs; [
      nushell
    ];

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
