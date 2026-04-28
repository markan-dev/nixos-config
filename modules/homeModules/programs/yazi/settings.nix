{
  flake.homeModules.yazi = {
    programs.yazi.settings = {
      plugin = {
        prepend_fetchers = [
          {
            id = "git";
            url = "*";
            run = "git";
          }
          {
            id = "git";
            url = "*/";
            run = "git";
          }
        ];
      };
      mgr = {
        scrolloff = 255;
        ratio = [1 2 3];
      };
    };
  };
}
