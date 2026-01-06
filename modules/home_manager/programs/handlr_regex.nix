{
  lib,
  config,
  pkgs,
  ...
}: let
  cfg = config.custom.programs.handlr-regex;
  global = config.custom.global;
in {
  options.custom.programs.handlr-regex = {
    enable = lib.mkEnableOption "handlr-regex";
  };

  config = lib.mkIf cfg.enable {
    home.packages = with pkgs; [
      handlr-regex
      wofi
      (writeShellScriptBin "xdg-open" ''
        handlr open "$@"
      '')
    ];

    xdg.configFile."handlr/handlr.toml".text = with global.cmd; ''
      enable_selector = true
      selector = "${appSelector}"
      term_exec_args = "-e"
    '';
  };
}
