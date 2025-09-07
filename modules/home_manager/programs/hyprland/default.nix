{
  lib,
  config,
  ...
}: let
  cfg = config.custom.programs.hyprland;
in {
  options.custom.programs.hyprland = {
    enable = lib.mkEnableOption "hyprland";
    autostartApps = lib.mkOption {default = {};};
    defaultWorkspace = lib.mkOption {default = 1;};
    screenshotDir = lib.mkOption {default = "${config.home.homeDirectory}/Pictures/screenshots";};

    input = {
      layout = lib.mkOption {default = "en";};
      repeat = {
        delay = lib.mkOption {
          default = 200;
        };
        rate = lib.mkOption {
          default = 25;
        };
      };
      options = lib.mkOption {default = "";};
      disableTouchpadWhileTyping = lib.mkOption {default = true;};
    };

    binds = {
      enable = lib.mkEnableOption "hyprlandBinds";
      mainMod = lib.mkOption {default = "SUPER";};
      resizeWindowStep = lib.mkOption {default = 50;};
      zoomStep = lib.mkOption {default = 0.5;};
      vimMode = lib.mkOption {default = false;};
    };
  };

  imports = [
    ./binds.nix
    ./general.nix
  ];

  config = lib.mkIf cfg.enable {
    wayland.windowManager.hyprland.enable = true;
  };
}
