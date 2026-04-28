{
  flake.homeModules.auto-mount = {
    config = {
      services.udiskie = {
        enable = true;
        tray = "never";
      };
    };
  };
}
