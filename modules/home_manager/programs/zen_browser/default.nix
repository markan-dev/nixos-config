{ lib, ... }:
{
  options.custom.programs.zen-browser = {
    enable = lib.mkEnableOption "zen-browser";
    clearCookies = lib.mkOption { default = false; };
    defaultSearchEngine = lib.mkOption { };
    extensions = lib.mkOption { default = { }; };
    profileName = lib.mkOption { default = "default"; };
    searchEngines = lib.mkOption { default = { }; };
    browserDevTools = lib.mkOption { default = false; };
    dns = {
      enable = lib.mkEnableOption "dns";
      provider = lib.mkOption { };
    };
  };

  imports = [
    ./policies.nix
    ./preferences.nix
    ./profiles.nix
    ./style.nix
  ];
}
