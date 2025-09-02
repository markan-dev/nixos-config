{ lib, ... }:
{
  options.custom.global = {
    cmd = lib.mkOption { };
    fontFamily = lib.mkOption { };
    scripts = lib.mkOption { };
    wallpaperPath = lib.mkOption { };
    flakeUrl = lib.mkOption { };

    gap = lib.mkOption {
      default = 10;
    };

    border = {
      size = lib.mkOption { default = 2; };
      radius = lib.mkOption { default = 5; };
    };
  };
}
