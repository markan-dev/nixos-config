{
  flake.homeModules.mako = {
    services.mako = {
      enable = true;
      settings = {
        border-radius = 10;
        border-size = 1;
        default-timeout = 4000;
        format = ''<b>%s</b>\n<i>%b</i>'';
        history = false;
        icon-border-radius = 2;
        ignore-timeout = true;
        margin = "0,0,10";
        outer-margin = "0,16";
        padding = 20;
        width = 400;
      };
    };
  };
}
