{ lib, ... }:
{
  imports = [
    ./cmd.nix
    ./scripts.nix
  ];

  options.custom.global = {
    cmd = lib.mkOption { };
    fontFamily = lib.mkOption { };
    scripts = lib.mkOption { };
    wallpaperPath = lib.mkOption { };
    flakeDir = lib.mkOption { };

    gap = lib.mkOption {
      default = 10;
    };

    border = {
      size = lib.mkOption { default = 2; };
      radius = lib.mkOption { default = 5; };
    };
  };
}
