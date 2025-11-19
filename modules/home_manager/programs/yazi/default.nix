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
    ./keymap.nix
    ./open.nix
    ./opener.nix
    ./plugins.nix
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

      settings.mgr = {
        linemode = "size";
        scrolloff = 255;

        ratio = [
          1
          2
          3
        ];
      };
    };
  };
}
