{
  flake.homeModules.keepassxc = {config, ...}: {
    config = {
      programs.keepassxc.enable = true;

      mutable-config.keepassxc = {
        config = ./config;
        dir = "${config.xdg.configHome}/keepassxc";
      };
    };
  };
}
