{
  flake.nixosModules.scanning = {pkgs, ...}: {
    hardware.sane = {
      enable = true;
      extraBackends = [pkgs.sane-airscan];
      disabledDefaultBackends = ["escl"];
    };
    services.ipp-usb.enable = true;
  };
}
