{
  lib,
  config,
  ...
}: let
  cfg = config.custom.programs.neovim;
in {
  options.custom.programs.neovim = {
    enable = lib.mkEnableOption "neovim";
  };

  config = lib.mkIf cfg.enable {
    programs.neovim.enable = true;
  };
}
