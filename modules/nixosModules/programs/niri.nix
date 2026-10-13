{
  flake.nixosModules.niri = {pkgs, ...}: {
    programs.niri = {
      enable = true;
      useNautilus = false;
    };

    xdg.portal = {
      enable = true;
      extraPortals = [
        pkgs.xdg-desktop-portal-gtk
      ];
    };
  };
}
