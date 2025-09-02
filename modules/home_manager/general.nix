{ config, osConfig, ... }:
let
  cfg = config.custom;
  global = config.custom.global;
in
{
  home = {
    username = cfg.username;
    homeDirectory = cfg.homeDir;
  };

  gtk = {
    enable = true;
    font = {
      name = global.fontFamily;
    };
  };

  home.sessionVariables = {
    NIX_BUILD_CORES = cfg.nixBuildCores;
  };

  home.stateVersion = osConfig.system.stateVersion;
}
