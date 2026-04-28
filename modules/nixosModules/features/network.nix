{
  flake.nixosModules.network = {
    networking = {
      networkmanager.enable = true;
      wireless.iwd.enable = true;
      networkmanager.wifi.backend = "iwd";
    };
  };
}
