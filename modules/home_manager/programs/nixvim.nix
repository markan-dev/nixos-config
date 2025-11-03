{
  lib,
  config,
  inputs,
  ...
}: let
  cfg = config.custom.programs.nixvim;
in {
  options.custom.programs.nixvim = {
    enable = lib.mkEnableOption "nixvim";
  };

  imports = [
    inputs.nixvim.homeModules.nixvim
  ];

  config = lib.mkIf cfg.enable {
    programs.nixvim = {
      enable = true;
    };
  };
}
