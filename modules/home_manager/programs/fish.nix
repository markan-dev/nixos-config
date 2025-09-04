{
  lib,
  config,
  ...
}: let
  cfg = config.custom.programs.fish;
in {
  options.custom.programs.fish = {
    enable = lib.mkEnableOption "fish";
    init = lib.mkOption {default = [];};
  };

  config = lib.mkIf cfg.enable {
    custom.programs.fish.init = ["set fish_greeting"];

    programs.fish = {
      enable = true;
      interactiveShellInit = lib.concatLines cfg.init;

      loginShellInit = ''
        if uwsm check may-start
          uwsm start hyprland
        end
      '';
    };
  };
}
