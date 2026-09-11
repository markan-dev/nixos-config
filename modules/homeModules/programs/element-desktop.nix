{self, ...}: {
  flake.homeModules.element-desktop = {pkgs, ...}: let
    pkgs' = self.packages.${pkgs.stdenv.hostPlatform.system};
  in {
    programs.element-desktop = {
      enable = true;
      package = pkgs'.element-desktop;
      settings.default_theme = "dark";
    };
  };
}
