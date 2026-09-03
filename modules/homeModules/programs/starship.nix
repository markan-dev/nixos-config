{
  flake.homeModules.starship = {
    programs.starship = {
      enable = true;
      settings = {
        add_newline = false;
      };
    };
  };
}
