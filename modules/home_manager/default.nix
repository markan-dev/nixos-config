{
  lib,
  config,
  inputs,
  osConfig,
  ...
}: let
  cfg = config.custom;
in {
  options.custom = {
    username = lib.mkOption {};
    nixBuildCores = lib.mkOption {default = 1;};
    homeDir = lib.mkOption {default = "/home/${cfg.username}";};
    interactiveShellInit = lib.mkOption {default = [];};
  };

  imports = [
    inputs.nix-colors.homeManagerModules.default
    ./common
    ./dark_theme.nix
    ./default_apps.nix
    ./global
    ./hyprland
    ./nix_shell_aliases.nix
    ./pointer_cursor.nix
    ./programs
    ./services
    ./user_dirs.nix
  ];

  config = {
    home = {
      username = cfg.username;
      homeDirectory = cfg.homeDir;
    };

    gtk = {
      enable = true;
      font = {
        name = cfg.global.fontFamily;
      };
    };

    home.sessionVariables = {
      NIX_BUILD_CORES = cfg.nixBuildCores;
    };

    home.stateVersion = osConfig.system.stateVersion;
  };
}
