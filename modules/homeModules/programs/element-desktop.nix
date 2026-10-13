{
  flake.homeModules.element-desktop = {
    programs.element-desktop = {
      enable = true;
      settings.default_theme = "dark";
    };
  };
}
