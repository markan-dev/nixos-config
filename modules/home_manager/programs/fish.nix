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
    programs.fish = {
      enable = true;
      interactiveShellInit = ''
        set fish_greeting
        fish_vi_key_bindings
      '';

      loginShellInit = ''
        if uwsm check may-start
          exec uwsm start hyprland
        end
      '';
    };
  };
}
