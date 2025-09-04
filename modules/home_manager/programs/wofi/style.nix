{
  lib,
  config,
  ...
}: let
  cfg = config.custom.programs.wofi;
  global = config.custom.global;
in {
  config = lib.mkIf cfg.enable {
    programs.wofi.style = with config.colorScheme.palette; ''
      window {
        background-color: #${base00};
        font-family: "${global.fontFamily}";
        font-size: 16px;
        color: #${base07};
      }

      #outer-box {
        padding: ${toString (2 * global.gap)}px;
      }

      #input {
        border: ${toString global.border.size}px solid #${base0D};
        background-color: #${base00};
        border-radius: ${toString global.border.radius}px;
        padding: ${toString (global.gap / 2)}px ${toString global.gap}px;
        box-shadow: none;
      }

      #scroll {
        margin-top: ${toString (2 * global.gap)}px;
      }

      #entry {
        padding: ${toString global.gap}px;
        border-radius: ${toString global.border.radius}px;
        outline: none;
      }

      #entry:selected {
        background-color: #${base0D};
      }

      #entry #text:selected {
        color: #${base00};
      }
    '';
  };
}
