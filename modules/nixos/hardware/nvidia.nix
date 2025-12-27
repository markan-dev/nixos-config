{
  lib,
  config,
  ...
}: let
  cfg = config.custom.hardware.nvidia;
in {
  options.custom.hardware.nvidia = {
    enable = lib.mkEnableOption "nvidia";

    buses = {
      amdgpu = lib.mkOption {default = "";};
      intel = lib.mkOption {default = "";};
      nvidia = lib.mkOption {default = "";};
    };
  };

  config = with builtins; let
    mkVideoDrivers = buses:
      buses
      |> lib.filterAttrs (_: bus: bus != "")
      |> attrNames;
  in
    lib.mkIf cfg.enable {
      services.xserver.videoDrivers = mkVideoDrivers {
        nvidia = cfg.buses.nvidia;
        modesetting = cfg.buses.intel;
        amdgpu = cfg.buses.amdgpu;
      };

      hardware.nvidia = {
        modesetting.enable = true;
        nvidiaSettings = false;
        open = true;

        prime = with cfg.buses; {
          amdgpuBusId = amdgpu;
          intelBusId = intel;
          nvidiaBusId = nvidia;
          sync.enable = true;
        };
      };
    };
}
