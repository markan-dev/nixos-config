{
  lib,
  config,
  ...
}: let
  cfg = config.custom.graphics.nvidia;
in {
  options.custom.graphics.nvidia = {
    enable = lib.mkEnableOption "nvidia";
  };

  config = lib.mkIf cfg.enable {
    services.xserver.videoDrivers = [
      "nvidia"
      "amdgpu"
    ];

    custom.unfreePackages = [
      "nvidia-settings"
      "nvidia-x11"
    ];

    hardware.nvidia = {
      modesetting.enable = true;
      powerManagement.enable = false;
      powerManagement.finegrained = true;
      open = true;

      prime = {
        offload = {
          enable = true;
          enableOffloadCmd = true;
          offloadCmdMainProgram = "prime-run";
        };
        nvidiaBusId = "PCI:1:0:0";
        amdgpuBusId = "PCI:34:0:0";
      };
    };
  };
}
