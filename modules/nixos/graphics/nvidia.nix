{
  lib,
  config,
  ...
}: let
  cfg = config.custom.graphics.nvidia;
in {
  options.custom.graphics.nvidia = {
    enable = lib.mkEnableOption "nvidia";

    prime = {
      enable = lib.mkEnableOption "prime";

      buses = {
        amdgpu = lib.mkOption {default = "";};
        intel = lib.mkOption {default = "";};
        nvidia = lib.mkOption {default = "";};
      };
    };
  };

  config = with builtins; let
    mkVideoDrivers = drivers:
      drivers
      |> lib.filterAttrs (_: enabled: enabled)
      |> attrNames;
  in
    lib.mkIf cfg.enable {
      services.xserver.videoDrivers = mkVideoDrivers {
        nvidia = cfg.prime.buses.nvidia != "";
        modesetting = cfg.prime.buses.intel != "";
        amdgpu = cfg.prime.buses.amdgpu != "";
      };

      custom.unfreePackages = [
        "nvidia-settings"
        "nvidia-x11"
      ];

      hardware.nvidia = {
        modesetting.enable = true;
        powerManagement.enable = false;
        powerManagement.finegrained = config.hardware.nvidia.prime.offload.enable;
        open = true;

        prime = with cfg.prime;
          lib.optionalAttrs enable {
            amdgpuBusId = buses.amdgpu;
            intelBusId = buses.intel;
            nvidiaBusId = buses.nvidia;
            sync.enable = true;
          };
      };

      specialisation = {
        on-the-go.configuration = {
          system.nixos.tags = ["on-the-go"];

          hardware.nvidia.prime = {
            sync.enable = lib.mkForce false;
            offload = {
              enable = lib.mkForce true;
              enableOffloadCmd = lib.mkForce true;
              offloadCmdMainProgram = "prime-run";
            };
          };
        };
      };
    };
}
