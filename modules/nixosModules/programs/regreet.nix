{
  flake.nixosModules.regreet = {pkgs, ...}: {
    services.displayManager.regreet = {
      enable = true;
      cageArgs = ["-s" "-d" "-m" "last"];
      font = {
        name = "JetbrainsMono Nerd Font";
        package = pkgs.nerd-fonts.jetbrains-mono;
      };
      theme = {
        name = "Adwaita-dark";
        package = pkgs.gnome-themes-extra;
      };
      cursorTheme = {
        name = "Bibata-Modern-Ice";
        package = pkgs.bibata-cursors;
      };
    };
  };
}
