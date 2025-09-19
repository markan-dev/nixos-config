{
  lib,
  config,
  pkgs,
  ...
}: let
  cfg = config.custom.services.hypridle;
  global = config.custom.global;
in {
  options.custom.services.hypridle = {
    enable = lib.mkEnableOption "hypridle";
    listener.enable = lib.mkOption {default = true;};
  };

  config = lib.mkIf cfg.enable {
    services.hypridle = {
      enable = true;
      settings = {
        general = {
          lock_cmd = global.cmd.lockScreen;
          before_sleep_cmd = "loginctl lock-session";
          after_sleep_cmd = "hyprctl dispatch dpms on";
        };

        listener = lib.optionalAttrs cfg.listener.enable (
          let
            brightnessctl = lib.getExe pkgs.brightnessctl;
          in [
            {
              timeout = 150;
              on-timeout = "${brightnessctl} -s set 10";
              on-resume = "${brightnessctl} -r";
            }
            {
              timeout = 150;
              on-timeout = "${brightnessctl} -sd rgb:kbd_backlight set 0";
              on-resume = "${brightnessctl} -rd rgb:kbd_backlight";
            }
            {
              timeout = 300;
              on-timeout = "loginctl lock-session";
            }

            {
              timeout = 330;
              on-timeout = "hyprctl dispatch dpms off";
              on-resume = "hyprctl dispatch dpms on && brightnessctl -r";
            }
            {
              timeout = 1800;
              on-timeout = "systemctl suspend";
            }
          ]
        );
      };
    };
  };
}
