{
  lib,
  config,
  inputs,
  ...
}:
let
  cfg = config.custom;
in
{
  options.custom = {
    username = lib.mkOption { };
    nixBuildCores = lib.mkOption { default = 1; };
    homeDir = lib.mkOption { default = "/home/${cfg.username}"; };
  };

  imports = [
    inputs.nix-colors.homeManagerModules.default
    ./dark_theme.nix
    ./default_apps.nix
    ./general.nix
    ./global.nix
    ./hyprland
    ./nix_shell_aliases.nix
    ./pointer_cursor.nix
    ./programs
    ./services
    ./termfilechooser.nix
    ./user_dirs.nix
  ];
}
