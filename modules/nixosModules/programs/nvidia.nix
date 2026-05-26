{
  flake.nixosModules.nvidia = {
    config,
    lib,
    ...
  }: {
    options.prefs = {
      nvidia.buses = {
        amdgpu = lib.mkOption {default = "";};
        intel = lib.mkOption {default = "";};
        nvidia = lib.mkOption {default = "";};
      };
    };

    config = let
      buses = config.prefs.nvidia.buses;
      mkVideoDrivers = buses:
        buses
        |> lib.filterAttrs (_: bus: bus != "")
        |> builtins.attrNames;
    in {
      services.xserver.videoDrivers = mkVideoDrivers {
        nvidia = buses.nvidia;
        modesetting = buses.intel;
        amdgpu = buses.amdgpu;
      };

      hardware.nvidia = {
        modesetting.enable = true;
        nvidiaSettings = false;
        open = true;

        prime = {
          amdgpuBusId = buses.amdgpu;
          intelBusId = buses.intel;
          nvidiaBusId = buses.nvidia;
          sync.enable = true;
        };
      };
    };
  };
}
