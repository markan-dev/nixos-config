{
  imports = [
    ../common
    ./hardware-configuration.nix
  ];

  custom = {
    battery = {
      criticalCapacity = 10;
      maxCapacity = 80;

      names = [
        "BAT0"
        "BAT1"
      ];
    };

    services = {
      tlp = {
        enable = true;
        optimizations = {
          CPU_BOOST = {
            ac = 1;
            bat = 1;
          };
          CPU_ENERGY_PERF_POLICY = {
            ac = "performance";
            bat = "performance";
          };
          CPU_HWP_DYN_BOOST = {
            ac = 1;
            bat = 1;
          };
          CPU_SCALING_GOVERNOR = {
            ac = "performance";
            bat = "performance";
          };
          PLATFORM_PROFILE = {
            ac = "performance";
            bat = "performance";
          };
        };
      };
    };
  };
}
