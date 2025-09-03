{
  lib,
  config,
  inputs,
  ...
}:
let
  enable = config.custom.common.disko;
in
{
  options.custom.common.disko = lib.mkEnableOption "disko";

  imports = [
    inputs.disko.nixosModules.disko
  ];

  config = lib.mkIf enable {
    disko.devices = {
      disk = {
        main = {
          type = "disk";
          content = {
            type = "gpt";
            partitions = {
              boot = {
                type = "EF02";
                size = "1M";
                priority = 1;
              };
              ESP = {
                size = "1G";
                type = "EF00";
                content = {
                  type = "filesystem";
                  format = "vfat";
                  mountpoint = "/boot";
                  mountOptions = [ "umask=0077" ];
                };
              };
              root = {
                size = "100%";
                content = {
                  type = "filesystem";
                  format = "ext4";
                  mountpoint = "/";
                };
              };
            };
          };
        };
      };
    };
  };
}
