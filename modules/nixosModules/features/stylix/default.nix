{inputs, ...}: {
  flake.nixosModules.stylix = {pkgs, ...}: {
    imports = [
      inputs.stylix.nixosModules.stylix
    ];

    config = {
      stylix = {
        enable = true;
        polarity = "dark";
        base16Scheme = "${pkgs.base16-schemes}/share/themes/onedark.yaml";
        image = ./lherrera_retro.jpg;

        cursor = {
          package = pkgs.bibata-cursors;
          name = "Bibata-Modern-Ice";
          size = 24;
        };

        icons = {
          enable = true;
          dark = "Adwaita";
          light = "Adwaita";
          package = pkgs.adwaita-icon-theme;
        };

        fonts = {
          sizes = {
            applications = 11;
            desktop = 13;
            popups = 13;
            terminal = 13;
          };
          serif = {
            package = pkgs.nerd-fonts.jetbrains-mono;
            name = "JetBrainsMonoNL Nerd Font";
          };

          sansSerif = {
            package = pkgs.nerd-fonts.jetbrains-mono;
            name = "JetBrainsMonoNL Nerd Font";
          };

          monospace = {
            package = pkgs.nerd-fonts.jetbrains-mono;
            name = "JetBrainsMono Nerd Font";
          };

          emoji = {
            package = pkgs.nerd-fonts.jetbrains-mono;
            name = "JetBrainsMonoNL Nerd Font";
          };
        };
      };
    };
  };
}
