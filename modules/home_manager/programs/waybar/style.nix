{
  lib,
  config,
  ...
}: let
  cfg = config.custom.programs.waybar;
  global = config.custom.global;
in {
  config = lib.mkIf cfg.enable {
    programs.waybar.style = with config.colorScheme.palette; ''
      #workspaces button.active {
        color: #${base08};
      }

      #window {
        color: #${base0C};
      }

      #network {
        color: #${base0E};
      }

      #bluetooth {
        color: #${base0D};
      }

      #backlight {
        color: #${base0A};
      }

      #pulseaudio {
        color: #${base0B};
      }

      #battery {
        color: #${base08};
      }

      #clock {
        color: #${base09};
      }

      button {
        padding: 0;
        border: none;
        outline: none;
        background: none;
        transition: none;
        text-shadow: none;
      }

      #waybar {
        opacity: 0.8;
        font-family: "${global.fontFamily}";
        font-weight: bold;
        font-size: 16px;
        color: #${base07};
        background: none;
      }

      #waybar > * {
        background-color: #${base01};
        border: ${toString global.border.size}px solid #${base04};
        border-radius: ${toString global.border.radius}px;
        margin: ${toString global.gap}px;
      }

      tooltip {
        background-color: #${base00};
        border: ${toString global.border.size}px solid #${base04};
        border-radius: ${toString global.border.radius}px;
        font-weight: bold;
        font-size: 16px;
        color: #${base07};
      }

      tooltip label {
        margin: 10px;
      }

      .modules-left,
      .modules-center,
      .modules-right {
        padding: 5px 8px;
      }

      .modules-left button,
      #window,
      .modules-right .module {
        margin: 0 8px;
      }

      #waybar.empty .modules-center {
        opacity: 0;
      }
    '';
  };
}
