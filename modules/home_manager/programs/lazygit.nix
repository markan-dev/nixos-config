{
  lib,
  config,
  ...
}: let
  cfg = config.custom.programs.lazygit;
  global = config.custom.global;
in {
  options.custom.programs.lazygit = {
    enable = lib.mkEnableOption "lazygit";
  };

  config = lib.mkIf cfg.enable {
    programs.lazygit = {
      enable = true;

      settings = {
        git = {
          autoFetch = false;
        };
        os = with global.cmd; {
          edit = "${terminalEditor} -- {{filename}}";
          editAtLine = "${terminalEditor} -- {{filename}}:{{line}}";
          editAtLineAndWait = "${terminalEditor} -- {{filename}}:{{line}}";
          openDirInEditor = "${terminalEditor} -- {{dir}}";
          editInTerminal = true;
        };
      };
    };
  };
}
