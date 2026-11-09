{
  flake.homeModules.nautilus = {pkgs, ...}: {
    home.packages = with pkgs; [
      nautilus
    ];

    dconf.settings = {
      "org/gnome/nautilus/preferences" = {
        default-folder-viewer = "list-view";
      };
      "org/gnome/nautilus/list-view" = {
        default-zoom-level = "small";
      };
    };
  };
}
