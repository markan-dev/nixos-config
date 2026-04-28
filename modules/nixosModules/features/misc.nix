{
  flake.nixosModules.misc = {
    security.polkit.enable = true;

    services = {
      udisks2.enable = true;
      power-profiles-daemon.enable = true;
      upower.enable = true;
    };

    environment.sessionVariables = {
      NIXOS_OZONE_WL = 1;
    };
  };
}
