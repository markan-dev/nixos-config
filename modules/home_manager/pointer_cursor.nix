{
  lib,
  config,
  pkgs,
  ...
}: let
  cfg = config.custom.pointerCursor;
in {
  options.custom.pointerCursor = {
    enable = lib.mkEnableOption "pointerCursor";
    package = lib.mkOption {default = pkgs.bibata-cursors;};
    name = lib.mkOption {default = "Bibata-Modern-Ice";};
  };

  config = lib.mkIf cfg.enable {
    home.pointerCursor = {
      gtk.enable = true;
      package = cfg.package;
      name = cfg.name;
      size = 24;
    };
  };
}
