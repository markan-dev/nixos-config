{ lib, ... }:
{
  options.custom.global = {
    cmd = lib.mkOption { };
    flakeDir = lib.mkOption { };
    fontFamily = lib.mkOption { };
    scripts = lib.mkOption { };
    wallpaperPath = lib.mkOption { };

    gap = lib.mkOption {
      default = 10;
    };

    border = {
      size = lib.mkOption { default = 2; };
      radius = lib.mkOption { default = 5; };
    };
  };
}
