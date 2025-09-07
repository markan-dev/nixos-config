{
  lib,
  config,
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
      settings.mgr = {
        ratio = [
          1
          2
          3
        ];
        linemode = "size";
        scrolloff = 255;
      };
    };
  };
}
