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
        background-color: #${base01};
        font-family: "${global.fontFamily}";
        font-size: 16px;
        color: #${base07};
      }

      #outer-box {
        padding: 20px;
      }

      #input {
        border: none;
        border-bottom: 1px solid #${base04};
        padding: 5px 10px;
        border-radius: 0;
        background: none;
        box-shadow: none;
      }

      #scroll {
        margin-top: 20px;
      }

      #entry {
        padding: 10px;
        border-radius: 4px;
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
