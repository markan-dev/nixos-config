{
  lib,
  config,
  pkgs,
  ...
}: let
  cfg = config.custom.programs.yazi;
in {
  options.custom.programs.yazi = {
    enable = lib.mkEnableOption "yazi";
    goToBinds = lib.mkOption {default = {};};
  };

  imports = [
    ./keymaps.nix
    ./settings.nix
  ];

  config = lib.mkIf cfg.enable {
    programs.yazi = {
      enable = true;
      initLua = ./init.lua;

      package = pkgs.yazi.override {
        _7zz = pkgs._7zz-rar;
      };

      extraPackages = with pkgs; [
        ueberzugpp
        nushell
      ];

      plugins = with pkgs.yaziPlugins; {
        inherit
          chmod
          mount
          sudo
          ;
      };
    };
  };
}
