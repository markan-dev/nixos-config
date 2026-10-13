{
  flake.nixosModules.scanning = {pkgs, ...}: {
    hardware.sane = {
      enable = true;
      extraBackends = [pkgs.sane-airscan];
      disabledDefaultBackends = ["escl"];
    };
  };
}
