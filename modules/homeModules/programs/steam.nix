{
  flake.homeModules.steam-patched = {
    xdg.desktopEntries.steam_patched = {
      name = "steam_patched";
      exec = "steam %U";
    };
  };
}
