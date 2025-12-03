{
  programs.nixvim.plugins.direnv = {
    enable = true;
    settings = {
      autoload_direnv = true;
      keybindings = {
        allow = "<Leader>da";
        deny = "<Leader>dd";
        reload = "<Leader>dr";
        edit = "<Leader>de";
      };
      notifications = {
        silent_autoload = false;
      };
    };
  };
}
