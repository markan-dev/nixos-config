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
    ./open.nix
    ./opener.nix
    ./plugin.nix
    ./settings.nix
    ./theme.nix
  ];

  config = lib.mkIf cfg.enable {
    programs.yazi = {
      enable = true;
      initLua = ./init.lua;
      shellWrapperName = "y";

      package = pkgs.yazi.override {
        _7zz = pkgs._7zz-rar;
      };

      extraPackages = with pkgs; [
        nushell
        ueberzugpp
      ];

      plugins = with pkgs.yaziPlugins; {
        inherit
          chmod
          git
          mount
          sudo
          ;
      };
    };
  };
}
