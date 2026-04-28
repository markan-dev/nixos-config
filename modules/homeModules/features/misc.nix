{
  flake.homeModules.misc = {
    services = {
      gnome-keyring.enable = true;
      ssh-agent.enable = true;
    };

    home.sessionVariables = {
      NIX_BUILD_CORES = 0;
    };
  };
}
