{
  flake.homeModules.librewolf = {config, ...}: {
    programs.librewolf = {
      enable = true;
      configPath = "${config.xdg.configHome}/librewolf/librewolf";
    };
  };
}
