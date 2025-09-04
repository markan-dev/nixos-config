{
  lib,
  config,
  ...
}: let
  cfg = config.custom.programs.fish;
in {
  options.custom.programs.fish = {
    enable = lib.mkEnableOption "fish";
  };

  config = lib.mkIf cfg.enable {
    custom.interactiveShellInit = ["set fish_greeting"];
    programs.fish = {
      enable = true;

      interactiveShellInit = lib.concatLines config.custom.interactiveShellInit;

      loginShellInit = ''
        if uwsm check may-start
          uwsm start hyprland
        end
      '';
    };
  };
}
